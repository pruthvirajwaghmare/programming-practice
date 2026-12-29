import java.util.Scanner;

public class ReverseString {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.print("Enter text: ");
        String text = input.nextLine();

        String reversed = new StringBuilder(text).reverse().toString();
        System.out.println("Reversed: " + reversed);
        input.close();
    }
}
