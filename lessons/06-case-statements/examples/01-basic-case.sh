#!/usr/bin/env bash
# case is a multi-branch on a single value using glob patterns.

read -p "Pick a fruit (apple/banana/cherry): " fruit

case "$fruit" in
  apple)   echo "Crisp and sweet." ;;
  banana)  echo "Yellow and curvy." ;;
  cherry)  echo "Small and red." ;;
  *)       echo "I don't know that one." ;;
esac
