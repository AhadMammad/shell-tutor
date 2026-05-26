#!/usr/bin/env bash
# Functions can call themselves. Each call gets a new $1..$N and (with 'local')
# a fresh scope.

factorial() {
  local n=$1
  if (( n <= 1 )); then
    echo 1
    return
  fi
  local prev
  prev=$(factorial $(( n - 1 )))
  echo $(( n * prev ))
}

for i in 0 1 2 3 4 5 6; do
  echo "$i! = $(factorial "$i")"
done
