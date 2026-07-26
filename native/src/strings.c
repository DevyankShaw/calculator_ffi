#include "../include/strings.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>


void print_message(const char* message) {
    if (message == NULL) {
        printf("[C Native] (NULL message received)\n");
        return;
    }
    printf("[C Native Output]: %s\n", message);
}

const char* get_version(void) {
    return "1.0.0-phase2";
}

char* reverse_string(const char* str) {
    if (str == NULL) {
        return NULL;
    }

    size_t len = strlen(str);
    char* reversed = (char*) malloc(len + 1); // Allocate length + 1 byte for null terminator '\0'

    if (reversed == NULL) {
        return NULL; // Allocation failed
    }

    for (size_t i = 0; i < len; i++) {
        reversed[i] = str[len - 1 - i];
    }

    reversed[len] = '\0'; // Null-terminate the new string
    return reversed;
}

void free_string(char* ptr) {
    if (ptr != NULL) {
        free(ptr);
    }
}

char* to_uppercase(char* str) {
    if (str == NULL) {
        return NULL;
    }

    size_t len = strlen(str);
    char* uppercase = (char*) malloc(len + 1); // Allocate length + 1 byte for null terminator '\0'

    if (uppercase == NULL) {
        return NULL; // Allocation failed
    }

    for (size_t i = 0; i < len; i++) {
        uppercase[i] = toupper(str[i]);
    }

    uppercase[len] = '\0'; // Null-terminate the new string
    return uppercase;
}

int count_vowels(const char* str) {
    if (str == NULL) {
        return 0;
    }

    size_t len = strlen(str);
    int count = 0;

    for (size_t i = 0; i < len; i++) {
        char c = tolower(str[i]);
        if (c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u') {
            count++;
        }
    }

    return count;
}
