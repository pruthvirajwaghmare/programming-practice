#include <stdio.h>

#define MAX 10

static int read_matrix(int matrix[MAX][MAX], int rows, int cols) {
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            if (scanf("%d", &matrix[i][j]) != 1) return 0;
        }
    }
    return 1;
}

int main(void) {
    int rows, cols;
    int first[MAX][MAX], second[MAX][MAX];

    printf("Rows and columns (1-%d each): ", MAX);
    if (scanf("%d %d", &rows, &cols) != 2 ||
        rows < 1 || rows > MAX || cols < 1 || cols > MAX) {
        printf("Invalid size.\n");
        return 1;
    }

    printf("Enter the first matrix, then the second:\n");
    if (!read_matrix(first, rows, cols) || !read_matrix(second, rows, cols)) {
        printf("Invalid number.\n");
        return 1;
    }

    printf("Sum:\n");
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) printf("%d ", first[i][j] + second[i][j]);
        printf("\n");
    }
    return 0;
}
