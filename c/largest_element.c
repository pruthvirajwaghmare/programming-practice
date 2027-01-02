#include <stdio.h>
int main(void) {
    int a[] = {12, 45, 7, 89, 23};
    int n = sizeof a / sizeof a[0], max = a[0];
    for (int i = 1; i < n; i++)
        if (a[i] > max) max = a[i];
    printf("Largest element: %d\n", max);
    return 0;
}
