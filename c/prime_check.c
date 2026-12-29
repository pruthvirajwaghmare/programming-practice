#include <stdio.h>

int main(void) {
    int n, is_prime = 1;

    printf("Enter a positive integer: ");
    if (scanf("%d", &n) != 1 || n < 1) {
        printf("Please enter a positive integer.\n");
        return 1;
    }

    if (n == 1) is_prime = 0;
    for (int i = 2; i <= n / i; i++) {
        if (n % i == 0) {
            is_prime = 0;
            break;
        }
    }

    printf("%d is %sprime.\n", n, is_prime ? "" : "not ");
    return 0;
}
