#!/usr/bin/env bash
# $(( ... )) is the modern way to do integer arithmetic.

a=7
b=3

echo "a + b  = $(( a + b ))"
echo "a - b  = $(( a - b ))"
echo "a * b  = $(( a * b ))"
echo "a / b  = $(( a / b ))   (integer division, truncates)"
echo "a % b  = $(( a % b ))   (remainder)"
echo "a ** b = $(( a ** b ))  (exponentiation)"

# Inside $((...)) you can omit the $ before variable names.
n=10
echo "double = $(( n * 2 ))"
