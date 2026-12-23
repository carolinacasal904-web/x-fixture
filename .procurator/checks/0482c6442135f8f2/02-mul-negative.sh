#!/bin/sh
cd "$(dirname "$0")/../../.." || exit 1
if python3 -c 'from app import calc; assert calc.mul(-2, 3) == -6' 2>/dev/null; then
    echo "calc.mul(-2, 3) returns -6"
else
    echo "calc.mul(-2, 3) did not return -6"
    exit 1
fi
