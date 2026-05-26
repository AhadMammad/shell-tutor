#!/usr/bin/env bash
# Filename globbing. The shell expands patterns BEFORE the command runs.

mkdir -p /tmp/glob-demo
cd /tmp/glob-demo
touch a.txt b.txt c.log .hidden README

echo "*.txt        ->" *.txt          # a.txt b.txt
echo "*            ->" *              # everything visible (no dotfiles by default)

# By default, an unmatched glob expands to itself. shopt -s nullglob makes it expand to nothing.
shopt -s nullglob
echo "*.zzz (null) ->" *.zzz          # nothing — no error
shopt -u nullglob

# globstar lets ** match across directories.
shopt -s globstar
mkdir -p sub/inner
touch sub/x.txt sub/inner/y.txt
echo "**/*.txt     ->" **/*.txt       # a.txt b.txt sub/x.txt sub/inner/y.txt
shopt -u globstar

# Include hidden files in a single command without changing dotglob globally.
shopt -s dotglob
echo "* with dotglob ->" *
shopt -u dotglob

cd - > /dev/null
rm -rf /tmp/glob-demo
