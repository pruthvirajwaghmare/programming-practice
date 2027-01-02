public class ArraySum {
    public static void main(String[] args) {
        int sum = 0;
        for (int value : new int[] {10, 20, 30, 40}) sum += value;
        System.out.println("Sum: " + sum);
    }
}
