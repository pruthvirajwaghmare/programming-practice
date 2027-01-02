for number in (5, 10, 255):
    binary = format(number, "b")
    print(number, "->", binary, "->", int(binary, 2))
