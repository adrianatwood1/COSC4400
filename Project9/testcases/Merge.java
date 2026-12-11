class Merge {
    public static void main(String[] a) {
        Xinu.printint(new Sorter().run(10));
    }
}

class Sorter {
    int[] data;
    int[] tmp;

    public int run(int n) {
        int i;
        data = new int[n];
        tmp = new int[n];
        i = 0;
        while (i < n) {
            data[i] = (i * 7 + 3) - ((i * 7 + 3) / n) * n;
            i = i + 1;
        }
        Xinu.print("before:");
        Xinu.println();
        i = this.show(n);
        i = this.sort(0, n - 1);
        Xinu.print("after:");
        Xinu.println();
        i = this.show(n);
        return n;
    }

    public int show(int n) {
        int i;
        i = 0;
        while (i < n) {
            Xinu.printint(data[i]);
            i = i + 1;
        }
        return 0;
    }

    public int sort(int lo, int hi) {
        int mid;
        int x;
        if (lo < hi) {
            mid = (lo + hi) / 2;
            x = this.sort(lo, mid);
            x = this.sort(mid + 1, hi);
            x = this.merge(lo, mid, hi);
        } else {
        }
        return 0;
    }

    public int merge(int lo, int mid, int hi) {
        int i;
        int j;
        int k;
        i = lo;
        j = mid + 1;
        k = lo;
        while (i < mid + 1 && j < hi + 1) {
            if (data[i] < data[j] + 1) {
                tmp[k] = data[i];
                i = i + 1;
            } else {
                tmp[k] = data[j];
                j = j + 1;
            }
            k = k + 1;
        }
        while (i < mid + 1) {
            tmp[k] = data[i];
            i = i + 1;
            k = k + 1;
        }
        while (j < hi + 1) {
            tmp[k] = data[j];
            j = j + 1;
            k = k + 1;
        }
        k = lo;
        while (k < hi + 1) {
            data[k] = tmp[k];
            k = k + 1;
        }
        return 0;
    }
}