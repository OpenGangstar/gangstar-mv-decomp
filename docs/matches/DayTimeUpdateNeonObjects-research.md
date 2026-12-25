# DayTime::UpdateNeonObjects (0x31fcf0, 536 B): matched

## Update 2026-12-25: matched (r31-w6, attempt 16)

The function is now in `src/game/world/DayTime.cpp` and selected in `tu-day-time`. All 536 bytes, the relocations and the 32 bytes of `.data` at 0x677978 agree.

Attempts of this visit, each compiled inside `DayTime.cpp`:

| Attempt | Change against the previous form | Size | Differing bytes |
| --- | --- | --- | --- |
| 11 | both time windows tested by one inline helper `isInRange(now, start, duration)` | 536 | 212 |
| 12 | `hideEnd` as a local; begin, end, stride and lookup all through one pool view | 544 | 262 |
| 13 | separate `if (end != begin)` with a `do`/`while` loop, loop end read through the pool view | 552 | 228 |
| 14 | as 13, iterator built before the `if` | 552 | 218 |
| 15 | `while (it != end)`, end iterator from the mesh view before the loop and from the pool view after each step | 536 | 14 |
| 16 | end iterator declared before the first one, material read inside the lookup helper after the stride, plain type tests with `continue` | 536 | 0 |

What each part does:

- `isInRange` gives retail's order of the time blocks. The earlier idea that `now >= hideStart` must be predicted at 29 to 39 percent was not needed: with the helper all time
  tests stay at 50 percent. `hideEnd` as a local puts that sum in ip.
- Retail loads the stride and the end pointer again in the loop. RTL partial redundancy elimination joined the loop load with the load before the loop when both went
  through the same member declaration, and left them alone when they went through two different ones (forms 11 to 15).
- A `do`/`while` loop is predicted to continue at 86 percent, a loop with its test at the top at 91 percent. Only the second gives the block weights
  with which `now` stays in r5 and r6.
- A condition that contains an inline call (`info->getType() == 8 || ...`) is evaluated into a temporary first. The test of the flags then no longer guards the call of
  `IsNeonVisible` directly and gets 50 percent instead of 29. Without the calls the constants 32 and `&index` are cheaper than the pattern level, and the level gets sl.
- Two iterators in the order end, begin give the operand order of the first compare (`cmp r3, r4`).
- The two operands of the product are ordered by the age of their values, newest first. The stride has to be read before the material.

Inferred source: the helper `isInRange`, the second view `SSegmentPool` of the batch mesh, the refresh of the end iterator in the loop header, and the split type tests. Only their effect on
the code is known.

Correction: the fifth row of `sProgressivePattern` was `{0, 1, 0, 1, 1}` in all earlier forms. Retail has `{1, 0, 1, 1, 1}` at 0x67798c; the unit check found this.

## Earlier research: DayTime::UpdateNeonObjects (nonmatching)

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

`DayTimeUpdateNeonObjectsRevised.cpp` (removed after the match) was compiled inside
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
The last form is kept as `DayTimeUpdateNeonObjects.patch` (removed after the match), a difference against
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
