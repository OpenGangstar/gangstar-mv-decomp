# DayTime::UpdateNeonObjects (nonmatching)

- Symbol: `_ZN7DayTime17UpdateNeonObjectsEv`, retail 0x31fcf0, 536 bytes,
  area world. No WCH counterpart.
- Flags: `-fno-data-sections`. The function-static
  `sProgressivePattern[6][5]` lives in .data (`local_data`).
- Attempts: 4 of 6. Best: 528/536 bytes, diff_bytes=354,
  non_reloc_diff=268.
- What helped: reading `gNeonTransition` before the second conversion,
  and `__builtin_expect(... , 1)` on the fade-in condition. Together they
  give retail's block order up to the pattern compare.
- Remaining:
  - Retail keeps the chosen pattern in two registers on every incoming
    edge: sl for the final `m_neonPattern` store and r3 for the compare and
    table index. The draft uses r8 for all of them, so the tail blocks shift
    by 8 bytes.
  - The draft schedules the 3600000.0f literal load one instruction early.
  - Moving the time-state logic into an inline helper did not change the
    result, and neither did moving the declaration of `pattern`.

## Revised source (attempts 5 and 6, limit reached)

[DayTimeUpdateNeonObjectsRevised.cpp](DayTimeUpdateNeonObjectsRevised.cpp) was compiled inside
`src/game/world/DayTime.cpp` with the flags of unit `tu-day-time`. It is 536 of 536 bytes and still
not a match; zero match credit. It corrects four errors in the earlier draft, each read from retail:

- `gNeonTransition` gives the duration and `gStartHidingNeonTime` the start of the fade-out. The
  earlier draft had them the other way round.
- The last test is `now > hideStart + duration && now < showStart`, which gives pattern 0; every
  other time gives 5.
- Material type 7 goes through the `flags & 16` test as well, not only type 8.
- The pattern table is 6 by 5 and belongs to this function (`sProgressivePattern`).

Remaining differences:

- Retail keeps the pattern in sl for the final store and in r3 for the compare and the table index,
  and sets both on every incoming edge. GCC here uses r8 for both. An unsigned variable (attempt 5)
  and an unsigned copy (attempt 6) do not separate them.
- The 3600000.0f literal is loaded one instruction early.
- GCC folds the two material types into a range test. Two calls of an inline `isType(int)` keep the
  separate compares (attempt 6), but the object then is 544 bytes.
- The segment loop reuses the first load of the end pointer; retail loads it again after a skip.

## Round 21 (r21-d20)

The revised form was compiled again without a change: 536 of 536 bytes. Differences found, besides those listed above:

- The layout of the fade-out tests: retail puts the block for `now > hideStart + duration` directly after the first comparison with `hideStart`, and the
  fade-out calculation behind it. Here the order is the other way round.
- Retail loads the end pointer and the segment stride again in every iteration. Here partial redundancy elimination keeps both in registers.

The two registers for the pattern look like two values that are merged separately: one for the compare and the table index (r3), one for
the store (sl). A conversion between int and unsigned that GCC moves into the four incoming edges would give this. This is a hypothesis.
Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): `DayTimeUpdateNeonObjectsRevised.cpp` in today's `tu-day-time`: 536/536 bytes, 205 differing bytes.

## Round 29 (attempts 7 to 10, parked)

Four forms compiled inside `DayTime.cpp`, none better than the saved form in bytes, but several causes are now known.
The last form is kept as [DayTimeUpdateNeonObjects.patch](DayTimeUpdateNeonObjects.patch), a difference against
`DayTime.cpp` with the revised source inserted.

| Attempt | Form | Size | Differing bytes |
| --- | --- | --- | --- |
| 7 | `int level`, unsigned copy for the compare and the index, no `__builtin_expect`, `getType()` calls, stride read through an inline accessor | 552 | 363 |
| 8 | as 7 with `__builtin_expect` on the fade-in condition and an iterator class that carries the stride | 528 | 251 |
| 9 | as 8 without `__builtin_expect`, level computed by an inline function with returns | 552 | 363 |
| 10 | as 8 without `__builtin_expect`, fade-out test inverted so the pattern 0 test comes first in the source | 544 | 357 |

Causes read from the dumps:

- The hypothesis about the two pattern registers is right. A signed level with an unsigned copy gives two merged
  values, one for the store and one for the compare and the index, with both set on every incoming edge.
- This works only without `__builtin_expect`. With it the other arms get frequency 0, partial redundancy elimination
  does not insert the conversion there, and one register is left. The retail source therefore has no
  `__builtin_expect` on the fade-in condition, although the earlier form needed it for its layout.
- Separate `getType()` calls keep the two material type compares (8, then 7) and do not add instructions.
- What is left is the block order. Without `__builtin_expect` every comparison is predicted at 50 percent and the
  block reordering simulator then puts `showStart` failure code before the merge block. A sweep over the
  probabilities of the simulator gives retail's order only when the fade-in block has 0.61 or more on one of its two
  tests and `now >= hideStart` has 0.29 to 0.39 (50 percent for all of them does not give it).
  The 0.29 is the value for a block with a call, the 0.39 the value for an early return.
- Early returns in a small inline function do not help, because the function is inlined before branch prediction and
  the returns are gone by then. Their probabilities would only survive in a function that is inlined late.
- Retail also loads the end pointer again at the top of the loop. The iterator form still keeps it in a register.

Next: find a source in which `now >= hideStart` is predicted not taken, for example a time helper that is still a
call when branches are predicted. Attempts: 10.
