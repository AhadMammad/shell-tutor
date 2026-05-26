#!/usr/bin/env bash
# Two older forms of arithmetic. Prefer $(( )) and (( )), but recognize these.

# let is similar to (( )) but is a builtin command.
let "x = 4 + 5"
let "x += 1"
echo "let x = $x"

# expr is an external program. It uses the shell's argument list, so each operator
# and operand must be a separate argument and *...is...* must be escaped or quoted.
y=$(expr 4 + 5)
echo "expr y = $y"

# Bash supports different bases inside arithmetic with the base#number syntax.
hex=$(( 16#ff ))     # 255
bin=$(( 2#1010 ))    # 10
echo "0xff = $hex"
echo "0b1010 = $bin"

# Floating-point is NOT supported in builtin arithmetic. Use bc or awk.
half=$(echo "scale=2; 7/2" | bc)
echo "7/2 (float) = $half"
