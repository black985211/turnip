#!/bin/dash
# test1.sh - test turnip-submit

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-add
chmod 755 turnip-submit
./turnip-add lab1 multiply.tests >/dev/null 2>&1

# wrong number of arguments
output=$(./turnip-submit 2>&1)
expected="usage: turnip-submit <assignment> <zid> <filename>"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-submit Expected output: $expected"
    exit 1
fi

# assignment format incorrect
output=$(./turnip-submit 1lab1 z1234567 multiply_right.py 2>&1)
expected="turnip-submit: invalid assignment: 1lab1"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-submit 1lab1 z1234567 multiply_right.py Expected output: $expected"
    exit 1
fi

# aassignment doesn't exist
output=$(./turnip-submit lab99 z1234567 multiply_right.py 2>&1)
expected="turnip-submit: assignment lab99 not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-submit lab99 z1234567 multiply_right.py Expected output: $expected"
    exit 1
fi

# zid format incorrect
output=$(./turnip-submit lab1 z123 multiply_right.py 2>&1)
expected="turnip-submit: invalid zid: z123"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-submit lab1 z123 multiply_right.py Expected output: $expected"
    exit 1
fi


# file doesn't exist
output=$(./turnip-submit lab1 z1234567 notexist.py 2>&1)
expected="turnip-submit: notexist.py: No such file or directory"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-submit lab1 z1234567 notexist.py Expected output: $expected"
    exit 1
fi


rm -rf .turnip
echo "All turnip-submit tests passed"

