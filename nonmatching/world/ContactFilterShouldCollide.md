# ContactFilter::ShouldCollide research

Inactive source for `_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_` (0x2a731c, 2884 bytes).
No credit. The body is complete: it makes the same calls, the same number of times, as retail.
The saved form compiles to 2860 bytes, 1312 listing lines against 1331; 1545 lines of the
normalised diff differ (attempt 4: 1584), mostly registers, stack slots and branch distances.

## Attempts (5 of 6)

1. Whole body, filter words as direct members of b2Shape, list pointer in a local: group and
   mask were tested with one word load.
2. A two-byte aligned b2FilterData struct (separate halfword tests as in retail), the
   static-first branch written first (stack slots of the position results in retail order), the
   list pointer read again for `push_back`.
3. Hint on the first mask test, search loop separate from the found case: the search loop is
   rotated (2097 differing lines).
4. STLport iterator comparison with a by-value `const_iterator`, the found case inside the
   loop, a hint on the group 999 test (1788 differing lines when it was made; 1584 with the
   current comparison script).
5. **Kept:** no hints; the category test as nested `if`s with a separate mask result; the found
   case leaves the loop and shares the final `return overlap && !ignored`.

## Findings

- Filter +0x22 (category, mask, group); group 999 on either side always passes the category test.
- Pair flags: +56 height overlap, +57 no lower limit (-999999), +58 bounded on both sides.
- A segment of type 10 (water) and a bounded pair with a segment skip the height limits.
- The second flag of each half is `isVehicle && type == 6 && top == 999999.0f` as one bool
  expression; the first one is set with an `if`.

## Remaining differences

Form 5 was merged into the current source again and compiled unchanged: 2860 bytes, and every
other function of the unit keeps its object code. A count of all instructions with registers
masked shows the same calls and memory accesses in both. What is left over are register copies,
branches, stack accesses and offsets, and the duplicated or missing instructions listed below.
The sixth attempt is unused, because no prediction explains all differences.

Block order and shape:

- Retail goes from a zero first mask test straight to the group 999 test (0x2a7374), which
  falls into the epilogue. The second mask test is out of line at 0x2a73aa. Ours goes on to the
  second mask test. The profile dump of form 5 has no heuristic for the mask tests (50% each),
  so retail's estimates at the top must differ; which source form gives them is not known.
- Retail has the comparison of the two group words twice, once after each zero category test
  (0x2a7362 and 0x2a739c). Ours has it once and jumps back to it.
- Retail sets the result to 0 in separate places: before the compare of the second 999 test
  (0x2a7382), after each carrier test (0x2a77be, 0x2a7978) and once for the empty filters, the
  state flag and the enter flags (0x2a7504). Ours has one place for all of them, directly in
  front of the epilogue. Why these blocks were not merged in retail is not known.
- The cold blocks from 0x2a7706 on come in a different order. This follows from the block
  frequencies; it was not traced block by block.
- The second found case lacks the zero extension of the overlap result (0x2a778c).

Registers and frame:

- Retail: first shape r4, second shape r5, second info r6, GOT base r7. Ours: GOT base r4,
  then r5, r6 and r7. The GOT base has a lower allocation priority in retail. Lower block
  frequencies around its uses would do that, but this was not shown.
- Retail spills the upper height of the second object (sp+20) and keeps the overlap result in
  fp; ours keeps the height in fp and the overlap in r9. Retail keeps the address of the Box2D
  bounds in r9; ours spills it (sp+32). The frame is 428 bytes against 420.
- The address `&body->xf` is formed before the vtable slot is loaded here, after it in retail.

Ruled out:

- Live range shrinking (`128t.lrs`) skips all 55 regions of form 5. One region, the block with
  the eight bounds computations, has 39 statements, exactly the limit at which it is still
  skipped. One more statement in that block could turn the pass on, so a new form has to be
  checked for this.
- The matched West Coast Hustle counterpart gets a similar top layout from `__builtin_prefetch`
  used as a profile hint. That is not ordinary source and is not proposed here.

## Next hypothesis

A natural form of the category test that compares the groups separately for each zero
category and returns false separately for the group 999 test. It has to explain the register
order and the frame size as well before the last attempt is worth using.

Free recheck 2026-12-25 (not counted): `ContactFilterShouldCollide.cpp` in today's `tu-physic-attributes`: 2860/2884 bytes, 2360 differing bytes.

Round 29, 2026-12-25: not compiled. No form is predicted to explain all differences, so the sixth attempt
stays unused (5 of 6). Parked.

Round 30, 2026-12-25: no attempt used (5 in total). The beginning of the retail listing was compared with the saved
source: retail repeats the group comparison after each zero category and sets the zero result on
each edge. No new form was justified by this, and no dumps were made.
