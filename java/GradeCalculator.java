import java.util.Scanner;

public class GradeCalculator {
    static char grade(double marks) {
        if (marks >= 90) return 'A';
        if (marks >= 75) return 'B';
        if (marks >= 60) return 'C';
        if (marks >= 40) return 'D';
        return 'F';
    }

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.print("Enter marks (0-100): ");
        if (!input.hasNextDouble()) {
            System.out.println("Invalid marks.");
            return;
        }
        double marks = input.nextDouble();
        if (!(marks >= 0 && marks <= 100)) {
            System.out.println("Marks must be from 0 to 100.");
            return;
        }
        System.out.println("Grade: " + grade(marks));
    }
}
