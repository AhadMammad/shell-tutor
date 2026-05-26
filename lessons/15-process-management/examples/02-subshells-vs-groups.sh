#!/usr/bin/env bash
# ( ... )  runs commands in a SUBSHELL — a child process. Var changes don't escape.
# { ... ;} runs commands in the CURRENT shell — var changes persist.

x=1

( x=99; echo "inside subshell: x=$x" )
echo "after subshell, x=$x"          # still 1

{ x=42; echo "inside group: x=$x"; }
echo "after group, x=$x"             # 42

# A common pattern: cd into a directory only for the next few commands.
( cd /tmp && ls | head -3 )
echo "we are still in: $PWD"

# Subshells inherit copies of variables but cannot mutate the parent's.
# This is also why the loop-after-pipe bug in lesson 11 happens.
