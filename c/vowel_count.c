#include <stdio.h>
#include <string.h>
#include <ctype.h>
int main(void) {
    const char *text = "Programming Practice";
    int count = 0;
    for (const char *p = text; *p; p++)
        if (strchr("aeiou", tolower((unsigned char)*p))) count++;
    printf("Vowels in \"%s\": %d\n", text, count);
    return 0;
}
