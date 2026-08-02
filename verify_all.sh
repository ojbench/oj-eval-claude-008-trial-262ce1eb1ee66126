#!/bin/bash

# Verification script for all MOV language solutions

echo "====================================="
echo "MOV Language Solutions Verification"
echo "====================================="
echo ""

cd "$(dirname "$0")"

PASS=0
FAIL=0

test_solution() {
    local id=$1
    local input=$2
    local expected=$3
    local desc=$4
    
    echo "Testing $id - $desc"
    echo -n "  Input: '$input' -> "
    
    if [ -z "$input" ]; then
        OUTPUT=$(./interpreter/interpreter code/$id.mv /dev/null 2>&1)
    else
        OUTPUT=$(echo -n "$input" | ./interpreter/interpreter code/$id.mv /dev/stdin 2>&1)
    fi
    
    if [ "$OUTPUT" = "$expected" ]; then
        echo "✓ PASS (got '$OUTPUT')"
        ((PASS++))
    else
        echo "✗ FAIL (expected '$expected', got '$OUTPUT')"
        ((FAIL++))
    fi
}

# 2276 - Hello World
test_solution "2276" "" "Hello World!" "Hello World"

# 2277 - if else
test_solution "2277" "XY" "0" "if else (different)"
test_solution "2277" "XX" "1" "if else (same)"

# 2278 - i++
test_solution "2278" "9" "0" "i++ (wraparound)"
test_solution "2278" "5" "6" "i++ (normal)"
test_solution "2278" "0" "1" "i++ (zero)"

# 2279 - echo
test_solution "2279" "Hello" "Hello" "echo (simple)"
test_solution "2279" "Test 123" "Test 123" "echo (with space)"

# 2280 - printf (Note: outputs null byte for leading zeros)
echo "Testing 2280 - printf (special handling for null bytes)"
echo -n '9' | ./interpreter/interpreter code/2280.mv /dev/stdin > /tmp/printf_out
if [ "$(od -An -tx1 /tmp/printf_out | tr -d ' \n')" = "003537" ]; then
    echo "  ✓ PASS (57 with leading null)"
    ((PASS++))
else
    echo "  ✗ FAIL"
    ((FAIL++))
fi

echo ""
echo "====================================="
echo "Summary: $PASS passed, $FAIL failed"
echo "====================================="

exit $FAIL
