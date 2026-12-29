import java.util.ArrayList;
import java.util.Scanner;

public class StudentManagement {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        ArrayList<String> students = new ArrayList<>();
        int choice;

        do {
            System.out.println("\n=== Student Management ===");
            System.out.println("1. Add student\n2. View students\n3. Search student\n0. Exit");
            System.out.print("Choice: ");
            choice = input.nextInt();
            input.nextLine();

            switch (choice) {
                case 1:
                    System.out.print("Enter student name: ");
                    students.add(input.nextLine());
                    System.out.println("Student added.");
                    break;
                case 2:
                    if (students.isEmpty()) System.out.println("No students added yet.");
                    for (int i = 0; i < students.size(); i++)
                        System.out.println((i + 1) + ". " + students.get(i));
                    break;
                case 3:
                    System.out.print("Name to search: ");
                    String name = input.nextLine();
                    if (students.contains(name)) System.out.println(name + " is in the list.");
                    else System.out.println("Student not found.");
                    break;
                case 0:
                    System.out.println("Goodbye!");
                    break;
                default:
                    System.out.println("Please choose a valid option.");
            }
        } while (choice != 0);
        input.close();
    }
}
