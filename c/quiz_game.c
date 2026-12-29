#include <stdio.h>

int main(void) {
    const char *questions[] = {
        "Which language is known as the mother of many modern languages?\n1. C\n2. HTML\n3. SQL\n",
        "What does CPU stand for?\n1. Computer Personal Unit\n2. Central Processing Unit\n3. Control Program Utility\n",
        "Which symbol ends most C statements?\n1. .\n2. :\n3. ;\n"
    };
    const int answers[] = {1, 2, 3};
    int choice, score = 0;

    printf("=== Beginner C Quiz ===\n");
    for (int i = 0; i < 3; i++) {
        printf("\nQuestion %d:\n%s", i + 1, questions[i]);
        printf("Your answer: ");
        if (scanf("%d", &choice) != 1) {
            printf("Invalid input. Please enter a number next time.\n");
            return 1;
        }
        if (choice == answers[i]) {
            printf("Correct!\n");
            score++;
        } else {
            printf("Not quite. Correct option: %d\n", answers[i]);
        }
    }
    printf("\nYour score: %d/3\n", score);
    return 0;
}
