#!/usr/bin/env bash
# case patterns use the same globs as filename matching:
#   *      any string
#   ?      one character
#   [...]  one character from the set
#   a|b    alternation

classify() {
  case "$1" in
    *.jpg|*.jpeg|*.png|*.gif) echo "$1 is an image" ;;
    *.mp3|*.wav|*.flac)       echo "$1 is audio" ;;
    *.sh)                     echo "$1 is a shell script" ;;
    [0-9]*)                   echo "$1 starts with a digit" ;;
    ?)                        echo "$1 is a single character" ;;
    "")                       echo "(empty input)" ;;
    *)                        echo "$1 is something else" ;;
  esac
}

classify "photo.jpg"
classify "song.mp3"
classify "deploy.sh"
classify "42-things"
classify "x"
classify ""
classify "README"
