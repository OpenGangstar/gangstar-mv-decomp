# find_range (nonmatching, near match)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_` | 0x326c95 | 258 | [FindRange.cpp](FindRange.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

The function is a recursive bisection, and GCC turns the tail recursion into the retail
loop. PLT externals: __aeabi_fcmpge, __aeabi_fcmple, __aeabi_fcmpgt, __aeabi_fcmplt and
__aeabi_fcmpeq.

The semantics are confirmed, including how outLo/outHi reloads show reference aliasing.
For `outHi = outLo`, retail reloads outLo after the outHi store. For `outLo = outHi`, the
value is forwarded.

The kept form (attempt 1) has the same instruction sequence as retail except for two
comparisons, which get their operands swapped:
- `middle > value` becomes `fcmplt(value, middle)`. Retail has `fcmpgt(middle, value)`.
- `middle < value` becomes `fcmpgt(value, middle)`. Retail has `fcmplt(middle, value)`.
The comparisons on low and high keep retail's operand order.

Attempts: 6. All 6 are used.
1. Float locals. Only the two swaps differ. This is the form kept here.
2. Writing `value < middle` and `value > middle`. GCC canonicalises them to the same code.
3. All `table[i]` uses written directly. Size changed.
4. `const float&` locals. Size changed.
5. `middle` loaded at the top. Size changed.
6. low/high as locals with `table[mid]` written directly. Diverged at +0xc.

Hypothesis: the operand order depends on SSA version or DECL ordering when fold
canonicalises the comparison. The original probably reaches `middle` through a form that
is neither a plain local nor a direct array expression, for example an inline accessor.
