#!/usr/bin/env bash
# Three terminators control flow after a match:
#   ;;   stop (most common)
#   ;&   fall through and run the *next* branch unconditionally
#   ;;&  continue testing remaining patterns

action="start"

case "$action" in
  start)
    echo "starting..."
    ;&                      # unconditionally also run "running"
  running)
    echo "running..."
    ;;
  stop)
    echo "stopping..."
    ;;
esac

echo "---"

# ;;& example: print every matching category.
file="archive.tar.gz"
case "$file" in
  *.gz)        echo "compressed (gzip)" ;;&
  *.tar*)      echo "tar archive" ;;&
  archive.*)   echo "named 'archive'" ;;&
  *)           echo "(end of dispatch)" ;;
esac
