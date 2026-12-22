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
