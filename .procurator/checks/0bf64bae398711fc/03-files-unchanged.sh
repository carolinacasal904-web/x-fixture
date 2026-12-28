#!/bin/sh
cd "$(git rev-parse --show-toplevel)" || exit 1
base=procurator/0482c6442135f8f2
git rev-parse -q --verify "$base" >/dev/null || base=origin/$base
for f in app/calc.py app/parse.py tests/test_calc.py README.md; do
  want=$(git rev-parse --verify -q "$base:$f") || { echo "FAIL: cannot read $f on $base"; exit 1; }
  if [ ! -f "$f" ] || [ "$(git hash-object --no-filters "$f")" != "$want" ]; then
    echo "FAIL: $f differs from $base"
    exit 1
  fi
done
echo "OK: the four files are byte-identical to $base"
