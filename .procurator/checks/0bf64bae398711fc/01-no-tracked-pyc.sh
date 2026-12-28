#!/bin/sh
# Looks at tracked files that still exist on disk, so it holds both before and after
# the build runner commits the deletions.
cd "$(git rev-parse --show-toplevel)" || exit 1
tracked=$(git ls-files) || exit 1
gone=$(git ls-files --deleted) || exit 1
left=$(printf '%s\n' "$tracked" | grep -E '\.pyc$|(^|/)__pycache__/' | while IFS= read -r f; do
  printf '%s\n' "$gone" | grep -qxF -- "$f" || printf '%s ' "$f"
done)
if [ -n "$left" ]; then
  echo "FAIL: tracked and still present: $left"
  exit 1
fi
echo "OK: no tracked .pyc or __pycache__ file remains (uncommitted deletions count as removed)"
