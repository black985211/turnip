#!/bin/dash
# test6.sh - test turnip-test 

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-add
chmod 755 turnip-submit
chmod 755 turnip-test

# .turnip doesn't exist
output=$(./turnip-test lab1 multiply_right.py 2>&1)
expected="turnip-test: turnip directory .turnip not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 2>&1

# wrong number of arguments
output=$(./turnip-test 2>&1)
expected="usage: turnip-test <assignment> <filename>"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-test Expected output: $expected"
    exit 1
fi

# assignment format incorrect
output=$(./turnip-test 1lab multiply_right.py 2>&1)
expected="turnip-test: invalid assignment: 1lab"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-test 1lab multiply_right.py Expected output: $expected"
    exit 1
fi

# assignment doesn't exist
output=$(./turnip-test lab99 multiply_right.py 2>&1)
expected="turnip-test: assignment lab99 not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "./turnip-test lab99 multiply_right.py Expected output: $expected"
    exit 1
fi

# file doesn't exist
output=$(./turnip-test lab1 notexist.sh 2>&1)
expected="turnip-test: notexist.sh not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "./turnip-test lab1 notexist.sh Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-test tests passed"