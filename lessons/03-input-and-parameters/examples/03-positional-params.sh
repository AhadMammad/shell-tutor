#!/usr/bin/env bash
# Positional parameters. Try:  ./03-positional-params.sh apple banana cherry

echo "Script name : $0"
echo "First arg   : $1"
echo "Second arg  : $2"
echo "All args (\$@): $@"
echo "All args (\$*): $*"
echo "Arg count   : $#"
echo "PID of shell: $$"
echo "Exit of last: $?"
