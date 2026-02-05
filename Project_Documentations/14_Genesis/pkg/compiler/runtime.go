package compiler

const RuntimeCSource = `
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Helper to read input from stdin
// Returns a malloc'd string containing the input input (newline trimmed)
char* read_input(char* prompt) {
    if (prompt != NULL) {
        printf("%s", prompt);
        fflush(stdout); // Ensure prompt is visible
    }

    char buffer[1024];
    if (fgets(buffer, sizeof(buffer), stdin) != NULL) {
        // Remove trailing newline if present
        size_t len = strlen(buffer);
        if (len > 0 && buffer[len-1] == '\n') {
            buffer[len-1] = '\0';
        }

        // Allocate memory and copy
        char* result = (char*)malloc(len + 1);
        strcpy(result, buffer);
        return result;
    }

    // Return empty string on error/EOF
    char* empty = (char*)malloc(1);
    *empty = '\0';
    return empty;
}

// Helper to concatenate two strings
// Returns a malloc'd new string
char* str_concat(char* a, char* b) {
    if (a == NULL) a = "";
    if (b == NULL) b = "";

    size_t alen = strlen(a);
    size_t blen = strlen(b);

    char* result = (char*)malloc(alen + blen + 1);
    strcpy(result, a);
    strcat(result, b);

    return result;
}
`
