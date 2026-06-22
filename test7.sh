#!/bin/dash
# test7.sh - test turnip-mark  errors

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-add
chmod 755 turnip-submit
chmod 755 turnip-mark

# .turnip doesn't exist
output=$(./turnip-mark lab1 2>&1)
expected="turnip-mark: turnip directory .turnip not found"
if [ "$output" = "$expected" ]; then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 2>&1

# wrong number of arguments
output=$(./turnip-mark 2>&1)
expected="usage: turnip-mark <assignment>"
if [ "$output" = "$expected" ]; then
    :
else
    echo "FAILED: ./turnip-mark  Expected output: $expected"
    exit 1
fi


# assignment format incorrect
output=$(./turnip-mark 1lab 2>&1)
expected="turnip-mark: invalid assignment: 1lab"
if [ "$output" = "$expected" ]; then
    :
else
    echo "./turnip-mark 1lab Expected output: $expected"
    exit 1
fi

# assignment doesn't exist
output=$(./turnip-mark lab99 2>&1)
expected="turnip-mark: assignment lab99 not found"
if [ "$output" = "$expected" ]; then
    :
else
    echo "FAILED: ./turnip-mark lab99 Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-mark tests passed"