#!/usr/bin/env bash
# C-style for loop: init; condition; step.

for (( i = 1; i <= 5; i++ )); do
  echo "i = $i"
done

# Step backwards.
for (( i = 10; i > 0; i -= 2 )); do
  echo "down: $i"
done

# break / continue work in any loop.
for (( i = 1; i <= 10; i++ )); do
  if (( i == 5 )); then
    continue            # skip 5
  fi
  if (( i == 8 )); then
    break               # stop entirely at 8
  fi
  echo "kept: $i"
done
