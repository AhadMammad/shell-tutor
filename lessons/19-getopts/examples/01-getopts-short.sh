#!/usr/bin/env bash
# getopts parses short POSIX-style options: -v, -o FILE, -ab (combined).
# The optstring is the list of accepted letters. A trailing ':' on a letter
# means it takes a value (e.g. "ho:v" -> -h, -o VALUE, -v).
# Leading ':' enables silent error reporting so we can handle errors ourselves.

usage() {
  cat <<EOF
usage: ${0##*/} [-v] [-o OUTPUT] [-n COUNT] [-h]
  -v          verbose
  -o OUTPUT   write to OUTPUT (default: stdout)
  -n COUNT    repeat COUNT times (default: 1)
  -h          show this help
EOF
}

verbose=0
output=""
count=1

while getopts ":vo:n:h" opt; do
  case "$opt" in
    v) verbose=1 ;;
    o) output=$OPTARG ;;
    n) count=$OPTARG ;;
    h) usage; exit 0 ;;
    \?) echo "unknown option: -$OPTARG" >&2; usage >&2; exit 2 ;;
    :)  echo "option -$OPTARG requires a value" >&2; exit 2 ;;
  esac
done
shift $(( OPTIND - 1 ))

(( verbose )) && echo "(verbose) count=$count output=$output positional=$*"

for (( i = 1; i <= count; i++ )); do
  msg="Hello from iteration $i"
  if [[ -n $output ]]; then
    echo "$msg" >> "$output"
  else
    echo "$msg"
  fi
done

[[ -n $output ]] && echo "wrote to $output"
