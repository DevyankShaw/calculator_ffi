#ifndef CALCULATOR_H
#define CALCULATOR_H

// Platform-specific export macro
#ifdef _WIN32
  #define EXPORT __declspec(dllexport)
#else
  #define EXPORT __attribute__((visibility("default")))
#endif

#ifdef __cplusplus
extern "C" {
#endif

/**
 * Adds two 32-bit integers.
 * 
 * @param a First operand
 * @param b Second operand
 * @return Sum of a and b
 */
EXPORT int add(int a, int b);

/**
 * Multiplies two 32-bit integers.
 * 
 * @param a First operand
 * @param b Second operand
 * @return Product of a and b
 */
EXPORT int multiply(int a, int b);

/**
 * Computes the factorial of an integer n.
 * 
 * @param n Non-negative integer
 * @return Factorial of n, or -1 if n < 0 (error condition)
 */
EXPORT int factorial(int n);

/**
 * Subtracts two 32-bit integers.
 * 
 * @param a First operand
 * @param b Second operand
 * @return Difference of a and b
 */
EXPORT int subtract(int a, int b);


/**
 * Computes the power of an integer base to an integer exponent.
 * 
 * @param base Base integer
 * @param exp Exponent integer
 * @return base raised to the power of exp, or -1 if exp < 0 (error condition)
 */
EXPORT int power(int base, int exp);

#ifdef __cplusplus
}
#endif

#endif // CALCULATOR_H
