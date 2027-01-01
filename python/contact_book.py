"""A small contact book kept in memory while the program runs."""


def main():
    contacts = {}

    while True:
        choice = input("1. Add  2. Search  3. List  0. Exit: ").strip()
        if choice == "0":
            break
        if choice == "1":
            name = input("Name: ").strip()
            phone = input("Phone: ").strip()
            if name and phone:
                contacts[name.lower()] = (name, phone)
                print("Saved.")
            else:
                print("Name and phone are required.")
        elif choice == "2":
            contact = contacts.get(input("Name: ").strip().lower())
            print(f"{contact[0]}: {contact[1]}" if contact else "Not found.")
        elif choice == "3":
            if not contacts:
                print("No contacts yet.")
            for name, phone in sorted(contacts.values()):
                print(f"{name}: {phone}")
        else:
            print("Unknown choice.")


if __name__ == "__main__":
    main()
