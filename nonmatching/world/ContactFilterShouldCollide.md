# ContactFilter::ShouldCollide research

Inactive source for `_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_` (0x2a731c, 2884 bytes).
No credit. The body is complete: it makes the same calls, the same number of times, as retail.
Ours ends at 0xb0c (last listed offset) against 0xb40, 1297 listing lines against 1331.

## Attempts (4)

1. Whole body, filter words as direct members of b2Shape, list pointer in a local: group and
   mask were tested with one word load.
2. A two-byte aligned b2FilterData struct (separate halfword tests as in retail), the
   static-first branch written first (stack slots of the position results in retail order), the
   list pointer read again for `push_back`.
3. Hint on the first mask test, search loop separate from the found case: the search loop is
   rotated (2097 differing lines).
4. **Kept:** STLport iterator comparison with a by-value `const_iterator`, the found case inside
   the loop, a hint on the group 999 test (1788 differing lines, mostly registers and branch
   distances).

## Findings

- Filter +0x22 (category, mask, group); group 999 on either side always passes the category test.
- Pair flags: +56 height overlap, +57 no lower limit (-999999), +58 bounded on both sides.
- A segment of type 10 (water) and a bounded pair with a segment skip the height limits.
- The second flag of each half is `isVehicle && type == 6 && top == 999999.0f` as one bool
  expression; the first one is set with an `if`.

## Open

- Block order at the top: retail falls from the first mask test into the 999 test and then into
  the epilogue; the two empty-filter returns share a far `movs r6, #0`.
- Retail keeps the GOT base in r7, the shapes in r4 and r5 and the second info in r6; ours uses
  r4, r5, r6 and r7. The frame is 420 bytes against 428.
- Both list searches test at the top in retail (`cmp r0, r2` with one back edge).
