# GetMetatype(int) (`_Z11GetMetatypei`, 0x32beec, 72 B)

- Source: `MetatypeSwap.cpp` (this directory, attempt 6 form).
- Flags: usual Thumb flags plus `-fno-rtti`, `verification_mode: miami_got_generic_v1`.
- GOT: gPhonePerf (slot 0x674edc, bool at +40) and gMetatypeSwaps (slot
  0x6753b0, 14 {from, to} int pairs).

## Result

Attempt 6, inside tu-spawn-point: 72 of 72 bytes. The code is the same except for the operand
order of the two compares: retail has `cmp r4, r0` (table entry, metatype), this source gives
`cmp r0, r4`. Limit reached (6 of 6).

Retail peels the first loop iteration. It compares `gMetatypeSwaps[0]` before the loop, then runs
`ptr += 8; i = 1`, and only then enters the rotated loop.

## Attempts

1. `for (i = 0; i < 14; ++i) if (from == m) return to;`: 64 B, plain rotated
   loop.
2. `while (from != m) { if (++i == 14) return m; }`: 64 B, same shape.
3. `for (i = 0; i < 14 && from != m; ++i);` with a post-check: 68 B, an extra
   `cmp i, #14` on the found path.

4. (r5) Inside tu-spawn-point, `for` with `break` after storing the result: 60 against 68
   (last instruction offsets), 6 diff lines, only the peeled iteration is missing.
5. (r5) `while (i < 14 && from != m) ++i; if (i < 14) m = to;`: 64, 8 lines, a second bound
   test on the found path.

6. (r17) The entry's `from` is read before the loop and again at the end of the loop body: 72 bytes,
   only the two operand orders differ.

## What attempt 6 shows

The tree pass `ch` copies a loop header only if the loop does not look like a do-while. With the load
at the end of the body, the header holds nothing but the compare and the latch is not empty. `ch` then
copies the compare and the first bound test, `i == 14` folds for i = 1, and that is retail's peeled
iteration.

## Next hypothesis (not compiled; needs a higher attempt limit)

GCC puts the older SSA name first in the compare. Here that is the parameter. Retail needs the value
from the table to be the older name, or the compare to be built with the load as its first operand
after the last pass that reorders it.
