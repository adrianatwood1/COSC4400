class Queens {
    public static void main(String[] a) {
        Xinu.printint(new Board().count(6));
    }
}

class Board {
    int[] col;
    int n;
    int found;

    public int count(int size) {
        int x;
        n = size;
        col = new int[n];
        found = 0;
        x = this.place(0);
        Xinu.print("solutions for ");
        Xinu.printint(n);
        return found;
    }

    public boolean safe(int row, int c) {
        int r;
        boolean ok;
        ok = true;
        r = 0;
        while (r < row && ok) {
            if (col[r] == c) {
                ok = false;
            } else if (col[r] - c == row - r) {
                ok = false;
            } else if (c - col[r] == row - r) {
                ok = false;
            } else {
            }
            r = r + 1;
        }
        return ok;
    }

    public int place(int row) {
        int c;
        int x;
        if (row == n) {
            found = found + 1;
            if (found == 1) {
                x = this.show();
            } else {
            }
        } else {
            c = 0;
            while (c < n) {
                if (this.safe(row, c)) {
                    col[row] = c;
                    x = this.place(row + 1);
                } else {
                }
                c = c + 1;
            }
        }
        return 0;
    }

    public int show() {
        int r;
        r = 0;
        while (r < n) {
            Xinu.printint(col[r]);
            r = r + 1;
        }
        Xinu.println();
        return 0;
    }
}