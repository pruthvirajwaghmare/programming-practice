"""A tiny command-line to-do list. Tasks are stored for this session only."""

tasks = []

while True:
    print("\n1. Add task  2. View tasks  3. Remove task  4. Exit")
    choice = input("Choose an option: ").strip()

    if choice == "1":
        task = input("Enter a task: ").strip()
        if task:
            tasks.append(task)
            print("Task added.")
        else:
            print("Task cannot be empty.")
    elif choice == "2":
        if not tasks:
            print("No tasks yet.")
        else:
            for index, task in enumerate(tasks, start=1):
                print(f"{index}. {task}")
    elif choice == "3":
        if not tasks:
            print("There are no tasks to remove.")
            continue
        try:
            index = int(input("Task number to remove: "))
            removed = tasks.pop(index - 1)
            print(f"Removed: {removed}")
        except (ValueError, IndexError):
            print("Please enter a valid task number.")
    elif choice == "4":
        print("Goodbye!")
        break
    else:
        print("Choose 1, 2, 3, or 4.")
