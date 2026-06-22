#!/bin/dash
# test2.sh - test turnip-summary

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-summary
chmod 755 turnip-add
# .turnip doesn't exist
output=$(./turnip-summary 2>&1)
expected="turnip-summary: turnip directory .turnip not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 2>&1

# wrong number of arguments
output=$(./turnip-summary lab1 2>&1)
expected="usage: turnip-summary"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-summary lab1 Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-summary tests passed"