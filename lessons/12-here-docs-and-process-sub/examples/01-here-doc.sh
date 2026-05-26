#!/usr/bin/env bash
# A here-document feeds a multi-line block of text as stdin to a command.
# Variables and command substitutions expand by default (like inside double quotes).

name="Ada"
cat <<EOF
Hello, $name.
Today is $(date +%A).
Your shell is $SHELL.
EOF

# Quoting the delimiter ('EOF') disables all expansion — useful for templates.
cat <<'EOF'
This stays literal: $name and $(date)
EOF

# <<- variant strips leading TAB characters so you can indent the heredoc.
# (Spaces are NOT stripped — must be tabs.)
indent_demo() {
	cat <<-EOF
		hello
		world
	EOF
}
indent_demo
