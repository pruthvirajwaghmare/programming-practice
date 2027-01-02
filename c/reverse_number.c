#include <stdio.h>
int main(void) {
    int n = 12345, reversed = 0;
    for (; n != 0; n /= 10) reversed = reversed * 10 + n % 10;
    printf("Reversed: %d\n", reversed);
    return 0;
}
