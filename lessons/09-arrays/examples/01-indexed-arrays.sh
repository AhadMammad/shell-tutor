#!/usr/bin/env bash
# Indexed arrays — zero-based, sparse, hold strings.

# Two ways to initialize.
fruits=(apple banana cherry)
declare -a colors
colors[0]="red"
colors[1]="green"
colors[2]="blue"

echo "First fruit  : ${fruits[0]}"
echo "Second color : ${colors[1]}"

# Length (number of elements, not max index).
echo "Fruit count  : ${#fruits[@]}"

# All elements: "${arr[@]}" keeps each element as a separate quoted word.
# "${arr[*]}" joins them by the first char of IFS — usually a space.
echo "All fruits   : ${fruits[*]}"

# Iterate over elements.
for f in "${fruits[@]}"; do
  echo "  - $f"
done

# Iterate over indices with !
for i in "${!fruits[@]}"; do
  echo "  [$i] = ${fruits[$i]}"
done

# Append in two ways.
fruits+=(date elderberry)
fruits[10]="fig"          # sparse — gap from 5 to 9 stays empty
echo "After appends: ${fruits[@]}"
echo "Length now   : ${#fruits[@]}"   # 6 — sparse gaps not counted
