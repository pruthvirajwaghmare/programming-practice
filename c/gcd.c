#include <stdio.h>
int main(void) {
    int a = 48, b = 18;
    printf("GCD of %d and %d is ", a, b);
    while (b != 0) { int r = a % b; a = b; b = r; }
    printf("%d\n", a);
    return 0;
}
