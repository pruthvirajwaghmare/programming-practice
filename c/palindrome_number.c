#include <stdio.h>

int main(void) {
    int number, original, reversed = 0;

    printf("Enter a non-negative integer: ");
    if (scanf("%d", &number) != 1 || number < 0) {
        printf("Invalid input.\n");
        return 1;
    }

    original = number;
    do {
        reversed = reversed * 10 + number % 10;
        number /= 10;
    } while (number > 0);

    if (original == reversed)
        printf("%d is a palindrome.\n", original);
    else
        printf("%d is not a palindrome.\n", original);

    return 0;
}
