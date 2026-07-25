#include "../include/calculator.h"

int add(int a, int b) {
    return a + b;
}

int multiply(int a, int b) {
    return a * b;
}

int factorial(int n) {
    if (n < 0) {
        return -1; // Error representation for negative inputs
    }
    
    int result = 1;
    for (int i = 1; i <= n; i++) {
        result *= i;
    }
    
    return result;
}

int subtract(int a, int b) {
    return a - b;
}

int power(int base, int exp) {
    if (exp < 0) {
        return -1; // Error: negative exponent
    }
    
    if (exp == 0) {
        return 1; // Any base^0 is 1
    }
    
    int result = 1;
    for (int i = 0; i < exp; i++) {
        result *= base;
    }
    
    return result;
}

