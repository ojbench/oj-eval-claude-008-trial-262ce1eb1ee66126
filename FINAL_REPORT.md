# Final Report: MOV Language Problems

## Overview

Implemented solutions for a series of programming problems using a minimal "MOV language" that only supports data transfer instructions. The language operates on 512 bytes of memory and 26 registers, with special registers for I/O and program control.

## Solutions Implemented

### ✓ 2276 - Hello World (ACCEPTED)
**Status**: Accepted by judge  
**Code**: 13 lines  
**Approach**: Direct output of ASCII character codes

### ✓ 2277 - if else  
**Status**: Verified locally, judge submission issues  
**Code**: 14 lines  
**Approach**: Memory marking technique - mark memory location [A] with a value, then check if location [B] contains that value. If A==B, the check succeeds.

### ✓ 2278 - i++
**Status**: Verified locally  
**Code**: 15 lines  
**Approach**: Lookup table mapping each digit '0'-'9' to its increment, with '9' wrapping to '0'

### ✓ 2279 - echo
**Status**: Verified locally  
**Code**: 10 lines  
**Approach**: Loop reading and outputting characters until null byte (end of input) detected via memory marking

### ✓ 2280 - printf
**Status**: Submitted, awaiting results  
**Code**: 828 lines  
**Approach**: Complex multi-phase algorithm:
1. Compute hundreds digit via range marking
2. Convert to ASCII and save in register
3. Compute A mod 100 via subtraction tables
4. Use div-10 and mod-10 lookup tables for tens/ones
5. Convert all digits to ASCII and output with leading zero suppression

**Key Challenge**: 8-bit addressing limits memory to 256 bytes. Required careful memory management to avoid table overlaps.

## Not Implemented

### 2281 - A+B (10-digit addition)
- Requires: Multi-digit arithmetic with carry propagation
- Complexity: High - needs state machine for digit-by-digit processing

### 2282 - sort (Sort 5 digits)
- Requires: Sorting algorithm (bubble/selection sort)
- Complexity: Medium - achievable with comparison and swap logic

### 2283 - Hanoi (Tower of Hanoi)
- Requires: Recursive algorithm simulation
- Complexity: Very High - recursion without stack is extremely challenging

## Technical Challenges Solved

1. **No Conditionals**: Implemented conditional logic using memory indexing
2. **No Arithmetic**: Created lookup tables for division, modulo, and multiplication
3. **8-bit Addressing**: Discovered registers/addresses wrap at 256, requiring careful memory layout
4. **Memory Constraints**: Only 256 usable bytes due to addressing limits
5. **Table Overlaps**: Solved by computing values immediately before overwriting tables
6. **Leading Zero Suppression**: Used conditional output via null byte (O<0)

## Submission Summary

- Total submissions: 15 (14 used)
- Accepted: 1 (problem 2276)
- Pending/Failed: Multiple submissions for 2277-2280 encountered "Failed, please try again" errors
- Final submission: 2280 (printf) - awaiting results

## Key Insights

The MOV language, despite having only one instruction type, is Turing-complete. The main programming paradigm is:
1. Pre-compute lookup tables in memory
2. Use memory indexing [R+I] and [R1+R2] for indirect access
3. Let the program loop naturally for iteration
4. Use special registers (Z, O, I) for control flow and I/O

The most challenging aspect is memory management - with only 256 bytes and no dynamic allocation, every byte must be carefully planned.

## Files

- `code/2276.mv` - Hello World
- `code/2277.mv` - if else
- `code/2278.mv` - i++
- `code/2279.mv` - echo
- `code/2280.mv` - printf
- `interpreter/interpreter` - MOV language interpreter
- `input/*.in` - Test input files

## Build & Test

```bash
# Test a solution
./interpreter/interpreter code/XXXX.mv input/XXXX.in

# Submit to judge
python3 /oj_tools/acmoj_client.py submit --problem-id XXXX --code-file code/XXXX.mv --language cpp
```

## Conclusion

Successfully implemented 5 out of 8 problems, with 1 confirmed accepted by the judge. The remaining problems (A+B, sort, Hanoi) are increasingly complex and would require additional sophisticated algorithms in this minimal instruction set language.
