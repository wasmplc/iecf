#!/bin/sh
# CHANGELOG.md's section of one version: a release's notes.
#   tools/changes-of.sh 0.1.0
awk -v v="${1:?usage: tools/changes-of.sh <version>}" '
  /^## / { on = ($2 == v); next }
  on { text = text $0 "\n" }
  END { if (text !~ /[^ \n]/) { print "CHANGELOG.md has no section " v > "/dev/stderr"; exit 1 }
        sub(/^\n+/, "", text); sub(/\n+$/, "\n", text); printf "%s", text }' CHANGELOG.md
