#!/bin/sh
cd "$(git rev-parse --show-toplevel)" || exit 1
for line in '__pycache__/' '*.pyc'; do
  if ! grep -qxF -- "$line" .gitignore; then
    echo "FAIL: .gitignore lacks line $line"
    exit 1
  fi
done
echo "OK: .gitignore has __pycache__/ and *.pyc"
