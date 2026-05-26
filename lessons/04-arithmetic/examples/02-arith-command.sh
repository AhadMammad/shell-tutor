#!/usr/bin/env bash
# (( ... )) is the arithmetic *command*. It returns success when the result is non-zero
# (the opposite of normal exit codes!) and supports C-style increments.

counter=0
(( counter++ ))     # post-increment
(( counter++ ))
(( ++counter ))     # pre-increment
echo "counter = $counter"

# (( expr )) is great for if-conditions because it returns success for non-zero.
x=5
if (( x > 3 )); then
  echo "$x is greater than 3"
fi

# Combine with compound assignments.
total=0
(( total += 10 ))
(( total += 7 ))
(( total *= 2 ))
echo "total = $total"
