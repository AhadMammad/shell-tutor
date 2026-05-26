#!/usr/bin/env bash
# Variable assignment and expansion. No spaces around the '='!

name="Ada"
year=1815
echo "Name: $name, year: $year"

# Curly braces disambiguate where the variable name ends.
greeting="Hello"
echo "${greeting}World"      # prints HelloWorld
echo "$greetingWorld"        # prints nothing — $greetingWorld is a different (unset) var

# readonly locks the value; trying to reassign is an error.
readonly LANGUAGE="bash"
echo "LANGUAGE=$LANGUAGE"

# unset removes a variable.
junk="will vanish"
unset junk
echo "junk after unset: '$junk'"
