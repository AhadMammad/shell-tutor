#!/usr/bin/env bash
# getopts handles short options only. For --long-options, parse by hand:
# walk the argument list and recognize --name and --name=VALUE forms.

usage() {
  cat <<EOF
usage: ${0##*/} [--verbose] [--output FILE] [--count N] [--help] [--] [args...]
EOF
}

verbose=0
output=""
count=1
positional=()

while [ $# -gt 0 ]; do
  case "$1" in
    --verbose)        verbose=1; shift ;;
    --output)         output=$2; shift 2 ;;
    --output=*)       output=${1#--output=}; shift ;;
    --count)          count=$2; shift 2 ;;
    --count=*)        count=${1#--count=}; shift ;;
    --help|-h)        usage; exit 0 ;;
    --)               shift; positional+=("$@"); break ;;
    --*)              echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
    *)                positional+=("$1"); shift ;;
  esac
done

# Restore positional args.
set -- "${positional[@]}"

echo "verbose=$verbose"
echo "output=$output"
echo "count=$count"
echo "positional: $*"
