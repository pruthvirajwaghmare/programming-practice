expenses = []

while True:
    print("\n=== Simple Expense Tracker ===")
    print("1. Add expense")
    print("2. Show expenses")
    print("3. Show total")
    print("0. Exit")
    choice = input("Choose an option: ")

    if choice == "1":
        description = input("What did you spend on? ").strip()
        try:
            amount = float(input("Amount: ₹"))
            if amount < 0:
                print("Amount cannot be negative.")
                continue
            expenses.append((description, amount))
            print("Expense saved.")
        except ValueError:
            print("Please enter a valid number.")
    elif choice == "2":
        if not expenses:
            print("No expenses recorded.")
        for description, amount in expenses:
            print(f"{description}: ₹{amount:.2f}")
    elif choice == "3":
        total = sum(amount for _, amount in expenses)
        print(f"Total spent: ₹{total:.2f}")
    elif choice == "0":
        print("Goodbye!")
        break
    else:
        print("Invalid option. Try again.")
