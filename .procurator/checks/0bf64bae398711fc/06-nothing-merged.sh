#!/bin/sh
# Draft status lives on GitHub and cannot be read from the repo; this checks only that nothing was merged here.
cd "$(git rev-parse --show-toplevel)" || exit 1
base=procurator/0482c6442135f8f2
git rev-parse -q --verify "$base" >/dev/null || base=origin/$base
merges=$(git rev-list --merges "$base..HEAD") || { echo "FAIL: cannot compare with $base"; exit 1; }
[ -z "$merges" ] || { echo "FAIL: merge commits present on top of $base"; exit 1; }
echo "OK: no merge commits on this branch (draft status is not checked here)"
