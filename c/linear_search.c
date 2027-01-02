#include <stdio.h>
int main(void) {
    int a[] = {4, 9, 1, 7, 3}, key = 7;
    int n = sizeof a / sizeof a[0];
    for (int i = 0; i < n; i++)
        if (a[i] == key) { printf("%d found at index %d\n", key, i); return 0; }
    printf("%d not found\n", key);
    return 0;
}
