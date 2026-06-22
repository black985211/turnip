#!/bin/dash
# test3.sh - test turnip-status 

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-status
chmod 755 turnip-add

# .turnip doesn't exist
output=$(./turnip-status z1234567 2>&1)
expected="turnip-status: turnip directory .turnip not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 

# no arguments
output=$(./turnip-status 2>&1)
expected="usage: turnip-status <zid>"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-status Expected output: $expected"
    exit 1
fi


# zid format incorrect
output=$(./turnip-status abc123 2>&1)
expected="turnip-status: invalid zid: abc123"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-status abc123 Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-status tests passed"