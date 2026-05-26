#!/usr/bin/env bash
# Functions can't return arbitrary values like in other languages.
# 'return N' sets the exit status (0-255) — used as a true/false signal.
# To return data, print it on stdout and capture with $(...).

is_even() {
  if (( $1 % 2 == 0 )); then
    return 0       # success = true
  else
    return 1       # failure = false
  fi
}

if is_even 4; then echo "4 is even"; fi
if ! is_even 7; then echo "7 is odd"; fi

# Return *data* via stdout.
square() {
  echo $(( $1 * $1 ))
}

result=$(square 9)
echo "9 squared = $result"

# A function's last command sets $? automatically.
last_status() {
  ls /no/such/path 2>/dev/null
}
last_status; echo "exit was $?"
