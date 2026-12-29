"""Generate a random password using Python's secure secrets module."""

import secrets
import string

length_text = input("Password length (8-64): ").strip()
if not length_text.isdigit() or not 8 <= int(length_text) <= 64:
    raise SystemExit("Please enter a length from 8 to 64.")

characters = string.ascii_letters + string.digits + "!@#$%^&*()-_=+"
password = "".join(secrets.choice(characters) for _ in range(int(length_text)))
print("Generated password:", password)
