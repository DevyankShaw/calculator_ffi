#ifndef STRINGS_H
#define STRINGS_H

#include "calculator.h" // EXPORT macro definition

#ifdef __cplusplus
extern "C" {
#endif

/**
 * Prints a null-terminated UTF-8 string passed from Dart to standard output.
 * 
 * @param message Null-terminated C string
 */
EXPORT void print_message(const char* message);

/**
 * Returns a pointer to a static, read-only version string.
 * Caller MUST NOT attempt to free this pointer.
 * 
 * @return Constant C string pointer
 */
EXPORT const char* get_version(void);

/**
 * Reverses a null-terminated UTF-8 string.
 * Allocates new memory on the heap for the result string.
 * The caller IS RESPONSIBLE for freeing the returned memory using free_string().
 * 
 * @param str Input null-terminated C string
 * @return Newly allocated reversed C string, or NULL on error
 */
EXPORT char* reverse_string(const char* str);

/**
 * Frees memory allocated by C functions (such as reverse_string).
 * 
 * @param ptr Pointer to heap memory allocated in C
 */
EXPORT void free_string(char* ptr);

/**
 * Converts a null-terminated UTF-8 string to uppercase.
 * Allocates new memory on the heap for the result string.
 * The caller IS RESPONSIBLE for freeing the returned memory using free_string().
 * 
 * @param str Input null-terminated C string
 * @return Newly allocated uppercase C string, or NULL on error
 */
EXPORT char* to_uppercase(char* str);

/**
 * Counts the number of vowels in a null-terminated UTF-8 string.
 * 
 * @param str Input null-terminated C string
 * @return Number of vowels in the string
 */
EXPORT int count_vowels(const char* str);

#ifdef __cplusplus
}
#endif

#endif // STRINGS_H
