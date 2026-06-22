#!/bin/dash
# test4.sh - test turnip-rm 

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1

# .turnip doesn't exist
output=$(./turnip-rm lab1 2>&1)
expected="turnip-rm: turnip directory .turnip not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: no .turnip directory Expected output: $expected"
    exit 1
fi

./turnip-add lab1 multiply.tests >/dev/null 

# wrong number of arguments
output=$(./turnip-rm 2>&1)
expected="usage: turnip-rm <assignment>"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-rm Expected output: $expected"
    exit 1
fi

# name format incorrect
output=$(./turnip-rm 1lab 2>&1)
expected="turnip-rm: invalid assignment: 1lab"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-rm 1lab Expected output: $expected"
    exit 1
fi

# assignment doesn't exist
output=$(./turnip-rm lab99 2>&1)
expected="turnip-rm: assignment lab99 not found"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-rm lab99 Expected output: $expected"
    exit 1
fi

rm -rf .turnip
echo "All turnip-rm tests passed"