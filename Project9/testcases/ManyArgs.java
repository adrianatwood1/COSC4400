class ManyArgs {
    public static void main(String[] a) {
        Xinu.printint(new Adder().sum(1, 2, 3, 4, 5, 6, 7, 8, 9, 10));
    }
}
class Adder {
    public int sum(int a, int b, int c, int d, int e, int f, int g, int h, int i, int j) {
        Xinu.printint(i);
        Xinu.printint(j);
        return a + b + c + d + e + f + g + h + i + j;
    }
}