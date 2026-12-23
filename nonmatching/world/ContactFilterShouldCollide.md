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

## Open

- Block order at the top. Retail goes from a zero first mask test to the group 999 test, which
  falls into the epilogue; ours goes on to the second mask test and puts the 999 test out of
  line. All `return false` paths share one block here. Retail has separate blocks for the
  999 test, for each of the two carrier tests and for the rest.
- Retail keeps the GOT base in r7, the shapes in r4 and r5 and the second info in r6; ours uses
  r4, r5, r6 and r7. The frame is 428 bytes in retail and 420 here; retail also spills the
  upper height of the second object.
- The second found case lacks the zero extension of the overlap result that retail has.
