#!/usr/bin/env bash
# Associative arrays map string keys to string values. Must be declared with -A.

declare -A capital
capital[France]="Paris"
capital[Germany]="Berlin"
capital[Japan]="Tokyo"

# Or initialize all at once.
declare -A score=(
  [Ada]=97
  [Linus]=88
  [Grace]=95
)

echo "Capital of France: ${capital[France]}"
echo "Ada's score      : ${score[Ada]}"

# Iterate over keys.
for country in "${!capital[@]}"; do
  echo "  $country -> ${capital[$country]}"
done

# Length: number of key/value pairs.
echo "Country count: ${#capital[@]}"

# Check whether a key exists.
if [[ -v capital[Germany] ]]; then
  echo "Germany is present"
fi

# Delete a key.
unset 'capital[Japan]'
echo "After unset Japan: keys = ${!capital[*]}"
