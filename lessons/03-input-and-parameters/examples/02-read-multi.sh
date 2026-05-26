#!/usr/bin/env bash
# Read several whitespace-separated fields at once.
# Try entering:  Ada Lovelace 1815

read -p "First Last Year: " first last year
echo "First: $first"
echo "Last : $last"
echo "Year : $year"

# Read a whole line into one variable using IFS= to disable splitting.
read -p "Full sentence: " -r line
echo "You wrote: [$line]"
