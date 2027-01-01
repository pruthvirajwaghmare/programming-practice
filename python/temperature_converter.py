"""Convert temperatures between Celsius and Fahrenheit."""


def main():
    choice = input("1. C to F  2. F to C: ").strip()
    if choice not in ("1", "2"):
        print("Unknown choice.")
        return

    try:
        value = float(input("Temperature: "))
    except ValueError:
        print("Invalid temperature.")
        return

    if choice == "1":
        print(f"{value * 9 / 5 + 32:.2f} F")
    else:
        print(f"{(value - 32) * 5 / 9:.2f} C")


if __name__ == "__main__":
    main()
