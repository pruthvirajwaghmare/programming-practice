#include <stdio.h>

#define MAX 100

int main(void) {
    int n, values[MAX];

    printf("How many numbers (1-%d)? ", MAX);
    if (scanf("%d", &n) != 1 || n < 1 || n > MAX) {
        printf("Invalid count.\n");
        return 1;
    }

    printf("Enter the numbers: ");
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &values[i]) != 1) {
            printf("Invalid number.\n");
            return 1;
        }
    }

    for (int pass = 0; pass < n - 1; pass++) {
        int swapped = 0;
        for (int i = 0; i < n - 1 - pass; i++) {
            if (values[i] > values[i + 1]) {
                int temp = values[i];
                values[i] = values[i + 1];
                values[i + 1] = temp;
                swapped = 1;
            }
        }
        if (!swapped) break;
    }

    printf("Sorted: ");
    for (int i = 0; i < n; i++) printf("%d ", values[i]);
    printf("\n");
    return 0;
}
