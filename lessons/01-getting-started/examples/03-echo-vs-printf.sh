#!/usr/bin/env bash
# echo is convenient; printf gives precise format control.

echo "echo prints a line and adds a newline."
echo -n "echo -n skips the newline. "
echo "(see how this stays on the same line?)"

# printf uses C-style format strings; %s = string, %d = integer, \n = newline.
printf "printf needs an explicit newline.\n"
printf "Name: %-10s Score: %3d\n" "Ada" 97
printf "Name: %-10s Score: %3d\n" "Linus" 88

# Exit status of the last command is in $?
true
echo "After 'true', \$? = $?"
false
echo "After 'false', \$? = $?"
