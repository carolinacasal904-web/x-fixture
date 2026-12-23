#!/bin/sh
cd "$(dirname "$0")/../../.." || exit 1
if python3 -c 'from app import calc; assert calc.mul(4, 5) == 20' 2>/dev/null; then
    echo "calc.mul(4, 5) returns 20"
else
    echo "calc.mul(4, 5) did not return 20"
    exit 1
fi
