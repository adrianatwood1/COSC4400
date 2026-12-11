#!/bin/bash
# Full compiler check: compiles each test with our compiler, builds it in the
# RISC-V playground, runs it on the backend with riscv-console, and compares
# what the program prints against the same test compiled and run with javac.
#
# Usage: ./check.sh              every test
#        ./check.sh Foo Bar      just these tests, full diffs
#        ./check.sh asm Foo      print our assembly for one test
#
# A test that reads input gets it from testcases/Foo.in, if that file exists.

REF=${REF:-~brylow/cosc4400/Projects}
PLAY=../riscv-minijava
TMP=$(mktemp -d)
trap 'rm -rf $TMP' EXIT

make > /dev/null 2>&1 || { echo "Compilation failed. Run make to see the errors."; exit 1; }

if [ "$1" = "asm" ]; then
    java -cp . Main.Main < testcases/$2.java
    exit 0
fi

if [ $# -gt 0 ]; then
    files=$(for n in "$@"; do echo testcases/$n.java; done); full=1
else
    # E_ and C_ tests are type errors and never make it to the backend
    files=$(for f in testcases/*.java; do
        case $(basename $f) in E_*|C_*) ;; *) echo $f ;; esac
    done); full=0
fi

# keep only what the program printed, without carriage returns or blank lines
board_output() {
    tr -d '\r' | sed -n '/=== Running MiniJava Program ===/,/=== End of Program ===/p' \
        | sed '1d;$d' | sed '/^$/d'
}

# riscv-console quits when its input runs out, so keep its input open, then
# stop it (like Ctrl-C) once End of Program shows up, or after 60s
run_board() {
    : > $TMP/raw.txt
    (cd $PLAY && { cat $1; sleep 70; } | riscv-console > $TMP/raw.txt 2>&1) &
    pid=$!
    for i in $(seq 1 120); do
        grep -q "=== End of Program ===" $TMP/raw.txt && break
        kill -0 $pid 2> /dev/null || break
        sleep 0.5
    done
    pkill -INT -P $pid 2> /dev/null; sleep 0.5; pkill -P $pid 2> /dev/null
    wait $pid 2> /dev/null
}

pass=0; fail=0; failed=""
for file in $files; do
    # rebuild if something (like an editor) removed our compiled Main
    [ -f Main/Main.class ] || make > /dev/null 2>&1
    name=$(basename $file .java)
    input=/dev/null
    [ -f testcases/$name.in ] && input=$(pwd)/testcases/$name.in

    # expected output: javac with Brylow's Xinu.java
    mkdir -p $TMP/$name
    cp $file $REF/Xinu.java $TMP/$name/
    if ! javac -d $TMP/$name $TMP/$name/*.java 2> $TMP/javac.txt; then
        echo "[SKIP] $file (javac rejected it)"; continue
    fi
    timeout 20 java -cp $TMP/$name $name < $input 2> /dev/null | tr -d '\r' | sed '/^$/d' > $TMP/expected.txt

    # our output: compile, build, run on the backend
    if ! timeout 20 java -cp . Main.Main < $file > $PLAY/program.S 2> $TMP/err.txt; then
        echo "[FAIL] $file   our compiler crashed:"; head -5 $TMP/err.txt
        fail=$((fail+1)); failed="$failed $name"; continue
    fi
    if ! (cd $PLAY && make > $TMP/build.txt 2>&1); then
        echo "[FAIL] $file   playground build failed:"; grep -i error $TMP/build.txt | head -5
        fail=$((fail+1)); failed="$failed $name"; continue
    fi
    run_board $input
    board_output < $TMP/raw.txt > $TMP/mine.txt

    # the board echoes typed input followed by a newline, which javac doesn't do
    if [ "$input" != "/dev/null" ]; then
        while read -r v; do
            perl -0777 -i -pe "s/\Q$v\E\n//" $TMP/mine.txt
        done < $input
    fi

    if ! grep -q "=== End of Program ===" $TMP/raw.txt; then
        echo "[FAIL] $file   never reached End of Program (crash or hang):"
        tr -d '\r' < $TMP/raw.txt | tail -5
        fail=$((fail+1)); failed="$failed $name"
    elif diff $TMP/mine.txt $TMP/expected.txt > $TMP/diff.txt; then
        echo "[PASS] $file"; pass=$((pass+1))
    else
        echo "[FAIL] $file   (< = board, > = javac)"
        if [ $full -eq 1 ]; then cat $TMP/diff.txt; else head -15 $TMP/diff.txt; fi
        fail=$((fail+1)); failed="$failed $name"
    fi
done

echo "----------------------------------------"
echo "pass=$pass fail=$fail"
[ -n "$failed" ] && echo "failed:$failed"
exit 0