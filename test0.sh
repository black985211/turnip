#!/bin/dash
# test0.sh - test turnip-add 

rm -rf .turnip
2041 fetch turnip >/dev/null 2>&1
chmod 755 turnip-add

# test first creation output
output=$(./turnip-add lab1 multiply.tests 2>&1)
expected="directory .turnip created
assignment lab1 created"
if [ "$output" = "$expected" ]
then
    :
else
    echo "FAILED: ./turnip-add lab1 multiply.tests Expected output: $expected" 
    exit 1
fi

 
# assignment already exists
output=$(./turnip-add lab1 multiply.tests 2>&1)
expected="turnip-add: assignment lab1 already exists"
if [ "$output" = "$expected" ] 
then
    :
else
    echo "FAILED: turnip-add lab1 multiply.tests Expected output: $expected"
    exit 1
fi
 
#  no arguments
output=$(./turnip-add 2>&1)
expected="usage: turnip-add <assignment> <tests>"
if [ "$output" = "$expected" ] 
then
    :
else
    echo "FAILED: ./turnip-add Expected output: $expected"
    exit 1
fi
 
# invalid assignment name 
output=$(./turnip-add 1lab1 multiply.tests 2>&1)
expected="turnip-add: invalid assignment: 1lab1"
if [ "$output" = "$expected" ] 
then
    :
else
    echo "FAILED: ./turnip-add 1lab1 multiply.tests Expected output: $expected"
    exit 1
fi
 
# ests file doesn't exist
output=$(./turnip-add lab3 notexist.tests 2>&1)
expected="turnip-add: notexist.tests: No such file or directory"
if [ "$output" = "$expected" ] 
then
    :
else
    echo "FAILED: ./turnip-add lab3 notexist.tests Expected output: $expected"
    exit 1
fi
 
rm -rf .turnip
echo "All turnip-add tests passed"