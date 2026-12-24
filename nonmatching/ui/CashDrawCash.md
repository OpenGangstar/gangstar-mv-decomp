# Cash::drawCash (nonmatching, near match)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZNK4Cash8drawCashEiRii` | 0x2b9c79 | 376 | [CashDrawCash.cpp](CashDrawCash.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

The source is adapted from WCH Cash.cpp, with these Miami changes:
- The signature is `(int amount, int& x, int y)`.
- Digit frames are computed as firstFrame (+48) plus `(c - '0')`.
- The '$', ',' and '.' frames are at +92, +96 and +100.
- Glyph widths are an inline GetFrameBoundingRect `[1] - [0]` that calls the function twice.
- The text is read as `signed char`. Retail sign-extends; plain `char` is unsigned on ARM.
- strlen is a PLT import (0x27e490).

The size matches and every byte up to +0x16e is identical. The only difference is in the
empty-string path, where two independent instructions are swapped. Retail does
`str r1,[sp,#12]` (extraWidth) and then `mov r8,r1` (frameCount); this build does them
in the reverse order.

Attempts: 6. All 6 are used.
1. Plain `char`. Size differed.
2. `signed char` text. Only the swap remains. This is the form kept here.
3. frameCount declared before extraWidth. Regressed at +0xfa.
4. Both counters at the top of the function. Same bytes as 2.
5. frameCount at the top and extraWidth after frames. Regressed at +0xfa.
6. Plain `char` with `-fsigned-char`, a flag other pool units use. Same bytes as 2: the
   swap at +0x16e remains.

## Round 21 diagnosis (r21-d9), no proposal

The kept form was recompiled unchanged, alone and as a member of the class in `tu-cash` (376 bytes, the same 4 bytes both times).

The two instructions are the PHI copies `extraWidth = 0` and `frameCount = 0` on the edge from the empty-string test. GCC
emits them in reverse order of the PHI nodes, and it creates the nodes in the order of the declaration UIDs modulo a prime. The kept form has
the UIDs extraWidth n, frameCount n + 1, i n + 2 (1816 to 1818 alone, 2394 to 2396 in the unit). Retail's order follows if
frameCount comes before extraWidth in that order. That is so when frameCount is declared first (forms 3 and 5, which then
differ at +0xfa, the compare of the second loop), or when `UID(frameCount)` is a multiple of the prime (31 or 61), so that the original
file had another number of declarations before this function. The second case cannot be proved from this function alone. Attempts: 6.
