"""Check whether two words or phrases are anagrams."""


def letters(text):
    return sorted(c for c in text.lower() if c.isalnum())


def main():
    first = input("First text: ")
    second = input("Second text: ")

    if not letters(first) or not letters(second):
        print("Please enter some letters or digits.")
    elif letters(first) == letters(second):
        print("They are anagrams.")
    else:
        print("They are not anagrams.")


if __name__ == "__main__":
    main()
