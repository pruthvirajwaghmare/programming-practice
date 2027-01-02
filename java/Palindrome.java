public class Palindrome {
    public static void main(String[] args) {
        String word = "madam";
        boolean result = new StringBuilder(word).reverse().toString().equals(word);
        System.out.println(word + " is palindrome: " + result);
    }
}
