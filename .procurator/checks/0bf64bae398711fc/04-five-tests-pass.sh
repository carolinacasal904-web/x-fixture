#!/bin/sh
cd "$(git rev-parse --show-toplevel)" || exit 1
out=$(PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests -v 2>&1) || { echo "FAIL: unittest exited non-zero"; exit 1; }
printf '%s\n' "$out" | grep -q '^Ran 5 tests ' || { echo "FAIL: did not run exactly 5 tests"; exit 1; }
printf '%s\n' "$out" | grep -qx 'OK' || { echo "FAIL: result is not a plain OK (skips or expected failures)"; exit 1; }
echo "OK: 5 tests ran and passed"
