class Strings {
    public static void main(String[] a) {
        Xinu.printint(new S().go());
    }
}

class S {
    public int go() {
        Xinu.print("plain");
        Xinu.println();
        Xinu.print("tab\there");
        Xinu.println();
        Xinu.print("quote \" inside");
        Xinu.println();
        Xinu.print("back\\slash");
        Xinu.println();
        Xinu.print("two\nlines");
        Xinu.println();
        Xinu.print("plain");
        Xinu.println();
        return 1;
    }
}