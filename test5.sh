#!/bin/dash
# test5.sh - test turnip-fetch 

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-add
chmod 755 turnip-submit
chmod 755 turnip-fetch

# .turnip doesn't exist
output=$(./turnip-fetch lab1 z1234567 2>&1)
expected="turnip-fetch: turnip directory .turnip not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 

# no arguments
output=$(./turnip-fetch 2>&1)
expected="usage: turnip-fetch <assignment> <zid> [n]"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-fetch Expected output: $expected"
    exit 1
fi


# assignment format incorrect
output=$(./turnip-fetch 1bad z1234567 2>&1)
expected="turnip-fetch: invalid assignment: 1bad"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-fetch 1bad z1234567 Expected output: $expected"
    exit 1
fi

# assignment doesn't exist
output=$(./turnip-fetch lab99 z1234567 2>&1)
expected="turnip-fetch: assignment lab99 not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-fetch lab99 z1234567 Expected output: $expected"
    exit 1
fi

# zid format incorrect
output=$(./turnip-fetch lab1 abc123 2>&1)
expected="turnip-fetch: invalid zid: abc123"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: invalid zid Expected output: $expected"
    exit 1
fi

# no submissions from this student
output=$(./turnip-fetch lab1 z7654321 2>&1)
expected="turnip-fetch: no submissions found for lab1"
if [ "$output" = "$expected" ]
then
    :
else
    echo "./turnip-fetch lab1 z7654321 Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-fetch tests passed"