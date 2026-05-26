#!/usr/bin/env bash
# select builds a numbered interactive menu. Press the matching number, then Enter.
# Press Ctrl-D (EOF) or pick "quit" to exit.

PS3="Choose an option > "
select choice in "Show date" "Show user" "List home" "quit"; do
  case "$choice" in
    "Show date")  date ;;
    "Show user")  whoami ;;
    "List home")  ls -1 "$HOME" | head -5 ;;
    "quit")       echo "bye"; break ;;
    *)            echo "invalid: $REPLY" ;;
  esac
done
