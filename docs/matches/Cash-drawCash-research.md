# Cash::drawCash (0x2b9c78, 376 B)

## Update 2026-12-25 (r30-w8): matched

`src/game/ui/Cash.cpp`, unit `tu-cash`, form 13 (13 attempts in total).

Form 12 with one change: the second loop reads `frames[i]` at each use and has no `frame` local. frameCount stays declared before extraWidth.

Why: copyprop2 releases the names of the two repeated reads after the names of the inlined GetFrameWidth. The first VRP pass takes the last
released name for the loop-closed frameCount, and that is now 77 instead of 110, below the 80 of `i`. The loop compare puts the
lower version first, so it is `cmp frameCount, i` as in retail. GCC still loads the frame once.

The history below is from before the match. The candidate files it names were removed (see Git history).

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

## Round 29 (r29-w3, 2026-12-25): attempts 7 to 12, all as a member of the class in `src/game/ui/Cash.cpp`

Rechecks, not counted: the kept form in the present unit, and in the unit with form 8 of updateCounter added: 376/376, the same 4 bytes both times.
The test of the alignment must be `!` of a `bool` field (retail has the `eors`). The unit now has a one-byte enum there, needed by draw2d, so
the rechecks used `!reinterpret_cast<const bool&>(alignment)`.

The attempts tested the declaration number idea of round 21. Fields of the known layouts were declared to move the numbers (a field moves them by 2):

7. A `bool isAlignedLeft()` accessor and all known fields: 372, no `eors`; frameCount is 2575.
8. Without the accessor: 376, the same 4 bytes; frameCount 2571.
9. Four words after +68: 376, the same 4 bytes; frameCount 2575.
10. frameCount 2573, a multiple of 31: 376, the same 4 bytes. So the table does not have 31 slots.
11. frameCount 2562, a multiple of 61: the PHI order changes. The result is 380, as this form also held the text in one more variable.
12. (`CashDrawCash-attempt12.patch`) frameCount declared first, and the second loop written `frameCount > i`: 376. The two stores at +0x16e are in retail's order. Only the operands
    of the two compares at +0xfa and +0x110 are exchanged (`cmp r4, sl` for `cmp sl, r4`), and the two branches follow.

So the declaration number has the same effect as declaring frameCount first, and is not needed.

What decides the compare: the loop header copy (ch) writes the test with the lower SSA version first. The version of frameCount after
the loop is a recycled name, handed out in the first VRP pass when the loops are put in loop-closed form. The first variable gets 110 and the second gets 80, and
the counter `i` has 84. Retail needs frameCount first in the list and below the version of `i`.
Next: form 12 with a small change before that pass that releases other names (for example the text or the width in one more or one less temporary), read from
the ssa, vrp1 and ch dumps.

Attempts: 12 in total, 6 in this round.
