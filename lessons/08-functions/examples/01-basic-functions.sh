#!/usr/bin/env bash
# Two equivalent ways to declare a function. Prefer the POSIX form (no `function` keyword).

greet() {
  echo "Hello, $1!"
}

function shout {           # bash-only form
  echo "${1^^}!!!"          # upper-case
}

greet "Ada"
shout "victory"

# Functions can be called multiple times; each call has its own $1..$N.
greet "Linus"
greet "Grace"
