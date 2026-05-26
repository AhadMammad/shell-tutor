#!/usr/bin/env bash
# for-each over an explicit list of words.

for color in red green blue; do
  echo "color: $color"
done

# Brace expansion generates ranges and sequences.
for n in {1..5}; do
  echo "n = $n"
done

# Step through a range with three values.
for n in {0..10..2}; do
  echo "even: $n"
done

# Iterate over the positional parameters with $@.
print_args() {
  for a in "$@"; do
    echo "  arg: $a"
  done
}
print_args one "two words" three
