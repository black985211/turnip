#!/bin/dash
# test8.sh - test turnip-test pass and fail results

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1

./turnip-add lab1 multiply.tests >/dev/null 2>&1

# test passing output
output=$(./turnip-test lab1 multiply_right.py 2>&1)

if echo "$output" | grep -q "3 tests passed, 0 tests failed"
then
    echo "PASSED: ./turnip-test lab1 multiply_right.py"
else
    echo "FAILED: ./turnip-test lab1 multiply_right.py"
    exit 1
fi

# test with some failures
output=$(./turnip-test lab1 multiply_wrong.sh 2>&1)

if echo "$output" | grep -q "tests failed"
then
    echo "PASSED: ./turnip-test lab1 multiply_wrong.sh"
else
    echo "FAILED: ./turnip-test lab1 multiply_wrong.sh"
    exit 1
fi


rm -rf .turnip
echo "turnip-test output tests passed"