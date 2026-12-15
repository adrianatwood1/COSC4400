class LabelMix {
    public static void main(String[] a) {
        Xinu.printint(new Board().go(4));
    }
}
class Board {
    public int go(int n) {
        int i;
        int x;
        i = 0;
        while (i < n) {
            if (i < 2) { x = this.row(i); } else { x = this.blank(); }
            i = i + 1;
        }
        Xinu.print("done");
        Xinu.println();
        return n;
    }
    public int row(int k) {
        int j;
        j = 0;
        while (j < 4) {
            if (j == k) { Xinu.print(" Q"); } else { Xinu.print(" ."); }
            j = j + 1;
        }
        Xinu.println();
        return 0;
    }
    public int blank() {
        Xinu.print("----");
        Xinu.println();
        return 1;
    }
}