#!/usr/bin/env bash
# set -x ("xtrace") prints each command as it runs. Great for debugging.
# Customize PS4 to include file:line and function name.

# A friendlier xtrace prompt.
export PS4='+ ${BASH_SOURCE##*/}:${LINENO}:${FUNCNAME[0]:-main}: '

# Turn tracing on locally, do something, turn it off again.
set -x
greet() {
  local who=$1
  echo "hello, $who"
}
greet "Ada"
total=$(( 3 + 4 ))
echo "total = $total"
set +x

echo "(tracing off)"
echo "End."
