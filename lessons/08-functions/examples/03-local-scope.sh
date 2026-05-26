#!/usr/bin/env bash
# Without 'local', a function's variables are global. Use 'local' to avoid clobbering.

counter=999            # outer scope

bad_count() {
  counter=0            # OVERWRITES the outer variable — surprise!
  (( counter++ ))
}

good_count() {
  local counter=0      # new variable, shadowed; outer counter untouched
  (( counter++ ))
  echo "inside good_count: counter=$counter"
}

good_count
echo "after good_count, outer counter = $counter"

bad_count
echo "after bad_count,  outer counter = $counter"
