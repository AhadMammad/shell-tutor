#!/usr/bin/env bash
# shift discards $1 and renumbers the rest. Useful for processing args one by one.
# Try:  ./04-shift.sh red green blue

while [ "$#" -gt 0 ]; do
  echo "Handling arg: $1   (remaining: $#)"
  shift
done

echo "Done. \$# is now $#"
