#!/usr/bin/env bash
# Strip prefixes and suffixes using parameter expansion. Patterns are *globs*, not regex.
#   ${var#pat}   shortest prefix match removed
#   ${var##pat}  longest prefix match removed
#   ${var%pat}   shortest suffix match removed
#   ${var%%pat}  longest suffix match removed

path="/home/ada/projects/shell-tutor/docs/index.html"

echo "filename     : ${path##*/}"          # index.html        (drop everything up to last /)
echo "directory    : ${path%/*}"           # /home/ada/.../docs (drop trailing /name)
echo "no extension : ${path%.*}"           # .../index
echo "extension    : ${path##*.}"          # html
echo "top dir      : ${path#/}"            # home/ada/...      (drop leading /)
echo "top dir alt  : ${path%%/*}"          # ""                (drop everything from first /)

# A real-world use: drop a prefix from a known set of paths.
url="https://example.com/path?x=1"
host=${url#*://}     # example.com/path?x=1
host=${host%%/*}     # example.com
echo "host = $host"
