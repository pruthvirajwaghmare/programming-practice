#include <stdio.h>
int main(void) {
    int n = 9875, sum = 0;
    for (int t = n; t != 0; t /= 10) sum += t % 10;
    printf("Sum of digits of %d is %d\n", n, sum);
    return 0;
}
