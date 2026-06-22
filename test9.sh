#!/bin/dash
# test9.sh - test turnip-mark pass results

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1

./turnip-add lab1 multiply.tests >/dev/null 2>&1

./turnip-submit lab1 z1234567 multiply_right.py >/dev/null 2>&1

# mark all passed
output=$(./turnip-mark lab1 2>&1)
if echo "$output" | grep -q "tests passed, 0 tests failed"; then
    echo "PASSED: ./turnip-mark lab1"
else
    echo "FAILED: ./turnip-mark lab1"
    exit 1
fi

rm -rf .turnip
echo "turnip-mark output tests passed"