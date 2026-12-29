"""Count words, characters, and lines in text entered by the user."""

print("Enter your text. Press Enter on an empty line to finish.")
lines = []

while True:
    line = input()
    if line == "":
        break
    lines.append(line)

text = "\n".join(lines)
words = text.split()

print("\nText statistics")
print("Characters (including spaces):", len(text))
print("Words:", len(words))
print("Lines:", len(lines))
