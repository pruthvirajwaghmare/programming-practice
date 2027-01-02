public class BankAccount {
    private double balance;
    void deposit(double amount) {
        if (amount > 0) balance += amount;
    }
    boolean withdraw(double amount) {
        if (amount <= 0 || amount > balance) return false;
        balance -= amount;
        return true;
    }
    public static void main(String[] args) {
        BankAccount account = new BankAccount();
        account.deposit(1000);
        account.withdraw(250);
        System.out.println("Balance: " + account.balance);
    }
}
