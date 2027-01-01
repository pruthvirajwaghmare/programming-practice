#include <iostream>

class BankAccount {
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) balance += amount;
        else std::cout << "Amount must be positive.\n";
    }

    void withdraw(double amount) {
        if (amount > 0 && amount <= balance) balance -= amount;
        else std::cout << "Invalid amount or insufficient balance.\n";
    }

    double getBalance() const { return balance; }
};

int main() {
    BankAccount account;
    int choice;
    double amount;

    while (true) {
        std::cout << "1. Deposit  2. Withdraw  3. Balance  0. Exit: ";
        if (!(std::cin >> choice) || choice == 0) break;
        if (choice == 1 || choice == 2) {
            std::cout << "Amount: ";
            if (!(std::cin >> amount)) break;
            if (choice == 1) account.deposit(amount);
            else account.withdraw(amount);
        } else if (choice == 3) {
            std::cout << "Balance: " << account.getBalance() << '\n';
        } else {
            std::cout << "Unknown choice.\n";
        }
    }
}
