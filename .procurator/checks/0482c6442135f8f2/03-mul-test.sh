#!/bin/sh
cd "$(dirname "$0")/../../.." || exit 1
if grep -q 'def test_mul' tests/test_calc.py && python3 -m unittest tests.test_calc.Calc.test_mul >/dev/null 2>&1; then
    echo "test_mul exists in tests/test_calc.py and passes"
else
    echo "test_mul is missing or failing"
    exit 1
fi
