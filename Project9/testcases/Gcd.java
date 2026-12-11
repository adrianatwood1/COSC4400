class Gcd {
    public static void main(String[] a) {
        Xinu.printint(new Euclid().run());
    }
}

class Euclid {
    public int gcd(int x, int y) {
        int t;
        while (0 < y) {
            t = x - (x / y) * y;
            x = y;
            y = t;
        }
        return x;
    }

    public int run() {
        Xinu.print("gcd(48, 18) = ");
        Xinu.printint(this.gcd(48, 18));
        Xinu.print("gcd(1071, 462) = ");
        Xinu.printint(this.gcd(1071, 462));
        Xinu.print("gcd(17, 5) = ");
        Xinu.printint(this.gcd(17, 5));
        return this.gcd(100, 75);
    }
}