import java.math.BigInteger;
import java.util.Scanner;

public class Factorial {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.print("Enter a number (0-1000): ");
        if (!input.hasNextInt()) {
            System.out.println("Invalid number.");
            return;
        }
        int n = input.nextInt();
        if (n < 0 || n > 1000) {
            System.out.println("Out of range.");
            return;
        }

        BigInteger result = BigInteger.ONE;
        for (int i = 2; i <= n; i++) {
            result = result.multiply(BigInteger.valueOf(i));
        }
        System.out.println(n + "! = " + result);
    }
}
