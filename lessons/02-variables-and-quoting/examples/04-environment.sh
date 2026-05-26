#!/usr/bin/env bash
# Local variables vs environment variables.

local_one="only visible to this shell"
export shared="visible to child processes"

echo "local_one = $local_one"
echo "shared    = $shared"

# A child bash process inherits exported vars only.
bash -c 'echo "child sees: local_one=[$local_one]  shared=[$shared]"'

# A few useful built-in environment variables.
echo "User    : $USER"
echo "Home    : $HOME"
echo "PWD     : $PWD"
echo "Shell   : $SHELL"
