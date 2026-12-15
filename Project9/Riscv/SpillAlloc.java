/**
 * register allocator: every temp that is not a real register
 * gets its own 8-byte stack slot. Each instruction loads the temps it
 * reads into scratch registers and stores the temp it writes afterwards.
 * Slow but always correct.
 * 
 */
package Riscv;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import Assem.Instr;
import Temp.Temp;

public class SpillAlloc {
    private RiscvFrame frame;
    private List<Instr> code;
    private PrintWriter out;
    private HashMap<Temp, Integer> slots = new HashMap<Temp, Integer>();
    private int framesize;
    private String name;
    private int spMoved = 0;

    private static final String[] useScratch = { "t0", "t1", "t4", "t5" };
    private static final String defScratch = "t2";

    public SpillAlloc(RiscvFrame frame, List<Instr> code, PrintWriter out){
        this.frame = frame;
        this.code = code;
        this.out = out;
        this.name = frame.name.toString();
    }

    private boolean isReg(Temp t){
        return frame.tempMap(t) != null;
    }

    private void giveSlot(Temp t, int[] next){
        if (t != null && !isReg(t) && !slots.containsKey(t)){
            slots.put(t, next[0]);
            next[0] += 8;
        }
    }

    // lays out the frame: outgoing args at the bottom, then the spill
    // slots, then the saved frame pointer at the top
    private void layout(){
        int[] next = { frame.maxArgOffset };
        for (Instr i : code){
            if (i.use != null){
                for (Temp t : i.use){
                    giveSlot(t, next);
                }
            }
            if (i.def != null){
                for (Temp t : i.def){
                    giveSlot(t, next);
                }
            }
        }
        int size = next[0] + 8;
        framesize = (size + 15) / 16 * 16;
    }

    private void emit(String s){
        out.println(s);
    }

    // load or store at sp + off, even when off is too big for 12 bits
    private void stack(String op, String reg, int off){
        off = off - spMoved;
        if (off >= -2048 && off <= 2047){
            emit("\t" + op + "\t" + reg + ",\t" + off + "(sp)");
        } else {
            emit("\tli\tt3,\t" + off);
            emit("\tadd\tt3,\tt3,\tsp");
            emit("\t" + op + "\t" + reg + ",\t0(t3)");
        }
    }

    // sp = sp + amount, or dst = sp + amount
    private void addSp(String dst, int amount){
        if (amount >= -2048 && amount <= 2047){
            emit("\taddi\t" + dst + ",\tsp,\t" + amount);
        } else {
            emit("\tli\tt3,\t" + amount);
            emit("\tadd\t" + dst + ",\tsp,\tt3");
        }
    }

    private String format(Instr i, String[] uses, String[] defs){
        String assem = i.assem;
        StringBuilder s = new StringBuilder();
        for (int k = 0; k < assem.length(); k++){
            char c = assem.charAt(k);
            if (c != '`'){
                s.append(c);
                continue;
            }
            char kind = assem.charAt(++k);
            if (kind == '`'){
                s.append('`');
                continue;
            }
            int n = Character.digit(assem.charAt(++k), 10);
            if (kind == 's'){
                s.append(uses[n]);
            } else if (kind == 'd'){
                s.append(defs[n]);
            } else if (kind == 'j'){
                s.append(i.jumps.get(n));
            } else if (kind == 'n'){
                s.append(i.names.get(n));
            } else {
                throw new Error("bad Assem format: " + assem);
            }
        }
        return s.toString();
    }

    private void rewrite(Instr i){
        if (i instanceof Assem.LABEL){
            emit(i.assem);
            return;
        }
        String[] uses = new String[0];
        String[] defs = new String[0];
        int scratch = 0;
        if (i.use != null){
            uses = new String[i.use.length];
            for (int k = 0; k < i.use.length; k++){
                Temp t = i.use[k];
                if (isReg(t)){
                    uses[k] = frame.tempMap(t);
                } else {
                    uses[k] = useScratch[scratch++];
                    stack("ld", uses[k], slots.get(t));
                }
            }
        }
        Temp spilledDef = null;
        if (i.def != null){
            defs = new String[i.def.length];
            for (int k = 0; k < i.def.length; k++){
                Temp t = i.def[k];
                if (isReg(t)){
                    defs[k] = frame.tempMap(t);
                } else {
                    defs[k] = defScratch;
                    spilledDef = t;
                }
            }
        }
        emit(format(i, uses, defs));
        if (i.def != null && i.def.length == 1 && i.def[0] == RiscvFrame.SP && i.assem.startsWith("\taddi")){
            String a = i.assem.trim();
            spMoved += Integer.parseInt(a.substring(a.lastIndexOf('\t') + 1).trim());
        }
        if (spilledDef != null){
            stack("sd", defScratch, slots.get(spilledDef));
        }
    }

    public void run(){
        layout();
        emit("\t.text");
        emit("\t.align\t4");
        emit("\t.globl\t" + name);
        emit(name + ":");
        emit(name + "_framesize=" + framesize);
        addSp("sp", -framesize);
        stack("sd", "s0", framesize - 8);
        addSp("s0", framesize);
        for (Instr i : code){
            rewrite(i);
        }
        emit("\t// return from " + name);
        stack("ld", "s0", framesize - 8);
        addSp("sp", framesize);
        emit("\tjr\tra");
    }
}