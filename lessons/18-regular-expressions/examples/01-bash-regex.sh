#!/usr/bin/env bash
# [[ string =~ regex ]] does ERE matching natively in bash.
# Don't quote the regex — quoting turns it into a literal pattern.
# Captures go into BASH_REMATCH: [0] is the whole match, [1..] are groups.

email="ada@example.com"
if [[ $email =~ ^([a-zA-Z0-9._%+-]+)@([a-zA-Z0-9.-]+\.[a-zA-Z]{2,})$ ]]; then
  echo "valid email"
  echo "  user:   ${BASH_REMATCH[1]}"
  echo "  domain: ${BASH_REMATCH[2]}"
else
  echo "invalid"
fi

# Multiple alternations.
for word in cat dog fish whale; do
  if [[ $word =~ ^(cat|dog|cow)$ ]]; then
    echo "$word is a household-ish pet"
  else
    echo "$word is something else"
  fi
done

# Anchors and character classes.
for s in "abc123" "123abc" "abcdef" ""; do
  if [[ $s =~ ^[a-z]+[0-9]+$ ]]; then
    echo "$s -> letters-then-digits"
  else
    echo "$s -> no"
  fi
done
