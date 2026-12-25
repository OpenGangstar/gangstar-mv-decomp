# PhysicAttributes::GetHeight (clamped overload) research

## Update 2026-12-26: matched

Attempt 22 (round 37, r37-w1) matches all 732 bytes at 0x2aea34 in `src/game/world/PhysicAttributes.cpp`; every other function of the unit stays exact.
It is attempt 14 with five additions. They leave no code of their own and are inferred only from the branch estimates that retail's block order needs:

- an object with an empty constructor in front of the inner `GetHeight` call. The label at the end of the constructor keeps the call out of the block behind the
  surface test, so the call heuristic does not apply there (the condition of round 30).
- an empty event and a second such object at the start of the ground part. The event is a call while the branches are estimated and is removed by late
  inlining. This makes the block of the `unknown200` test colder than the main path (the third condition of round 32).
- `unknown200` read through an inline function that returns `int`, compared with `> 0`, and a second event in the flat case. This gives
  the test of `unknown200` its own estimate (the fourth condition).

A scan with the block order simulator found that the first two conditions need the third within a narrow range before the form was compiled.
Each addition was then removed on its own to see whether it is needed. None can be left out alone:

| Attempt | Left out | Bytes | Different |
|---|---|---|---|
| 22 | nothing | 732 | 0 |
| 23 | the first constructor object | 728 | 115 |
| 24 | the second constructor object | 732 | 121 |
| 25 | the `int` helper and its comparison (`if (info.unknown200)`) | 740 | 421 |
| 26 | the event at the start of the ground part | 732 | 121 |
| 27 | the event in the flat case | 728 | 115 |

The match proves the bytes, not that the original source had these particular statements. Real code that was compiled out, such as profiling or debug
calls, would have the same effect. `vector3d::operator!=` was added to the class view. Attempts: 27 (6 in this visit).

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for `_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib`
(0x2aea34, 732 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- both `GetHeight` overloads:
  `float GetHeight(const vector3df&, float, int, bool)` and
  `float GetHeight(int, const vector3df&, bool, bool)`
- `vector3d::operator!=`, returning `other.X != X || other.Y != Y || other.Z != Z`

Measured diff: 708 code bytes against 728, 135 normalized lines. The call sequence and the
block order agree. Differences: retail has two more spill slots because it keeps the
`m_infos` pointer in r8 and forms `&m_infos[slot]` again after the `m_dirty` store, and it
holds the final height in a register separate from the compared one.

## Attempts (6)

1. In-place plane-normal test, with early returns or nested ifs: 704 bytes, 281 lines.
2. `const` references for the info record: 712 bytes, 236 lines.
3. `m_infos[slot]` everywhere: 712 bytes, 241 lines.
4. Plane-normal test through `operator!=`: 704 bytes, 155 lines. The inline operator
   changes the branch predictions, which fixes the block order.
5. A `PhysicInfo*` local for the returned record and a by-reference maximum: 712 bytes,
   149 lines; the early return moves up.
6. **Kept:** the pointer also set after the last store, and a by-value maximum: 135 lines.

## Next hypothesis

Find why the record address is formed again after the `m_dirty` store, for example an
inline member that takes the slot and sets the flag or the final height.

## Round 21 (r21-d14, no attempt used)

The saved form was compiled again unchanged in the unit's class views (712 bytes with its pool against 732, frame 44 against 52). The
libcalls agree in kind and order. The differences are:

- Retail keeps the `m_infos` pointer in r8 and the record in r7. It forms the record address again after the `m_dirty` store (0x112)
  and once more for the final store of Z (0x128), all from the same load of `m_infos`.
- Retail copies the clamped height into a second register (r4) on every path to the last maximum.
- Retail has two separate loads of the result, one after the final store and one for the paths without a result. Ours joins them.

The cross product finding of this round does not apply, because the function has no such call. No source form was found that explains the
repeated address. Attempts: 6 of 6.

## Round 29 (r29-w1): attempts 7 to 12

The saved source is now attempt 10. Only `vector3d::operator!=` has to be added to the present unit; it and this function are the only additions.

| Attempt | Form | Bytes (retail 732) |
|---|---|---|
| 7 | both maxima through `const T&`, `return m_infos[slot].position.Z` inside the branch | 744 |
| 8 | as the old form with `current`, first maximum as `if (ground > height) height = ground`, second through `const T&`, inner return | 728 |
| 9 | as 8, `height` assigned first and then stored, `current` a reference, last return reads `m_infos[slot]` | 748 |
| 10 | as 9 with early returns for both empty cases, `maxHeight` test through `m_infos[slot]` (**kept**) | 724 |
| 11 | as 10, `height = 999999.0f` as default and one test, `current` a pointer for both cases | 744 |
| 12 | as 11 with both tests in one `||` condition | 740 |

The three differences recorded in round 21 are explained and are gone in attempt 10:

- The second height register: the last maximum takes `height` by reference. `height` is then in memory during the redundancy passes, which gives
  two PHIs with the same arguments (r4 and sl in retail).
- The record address formed again after the `m_dirty` store: the `maxHeight` test and the maximum read `m_infos[slot]` after the assignment to
  `height`. The passes on trees then see separate loads of `m_infos`; partial redundancy elimination adds one after the
  `m_dirty` store. RTL joins the loads (r8), but not the additions.
- The address formed once more for the store of Z: the maximum is assigned to `height` before the store.
- The two loads of the result: there is a return of its own after the store.

From 0xae to the end, attempt 10 has retail's instructions apart from register names, one scheduled pair at 0x1a4, short branches, and the return for the empty cases.
One cause is left: both empty cases use one block (`mov r3, r8; ldr r0, [r3, #64]`, 0x134), so the record is one variable that reaches a
shared return. In attempt 10 each has its own return and its own register.

- Attempts 8 and 9 have the shared block, but the test of the result is 50 to 50 there. Block reordering then takes the longer trace,
  which is the return with the epilogue, and puts it first.
- Attempt 11 has it too, but jump threading leaves the main path at 5123 instead of about 3100, so the arithmetic moves into line.
- Attempt 12 shows that a `||` condition does not get the prediction of an early return for this block.

Next (not compiled): the body of attempt 10 inside the nested `if`s of attempt 9. Needed is a main path that is preferred over the shared return
at the test of the result, without a rise of its frequency. Attempts so far: 12.

## Round 30 (r30-w1): attempts 13 to 16, one block out of place

The saved source is now attempt 14: 728 bytes against 732, 115 different. Every instruction, register and stack slot agrees with retail
except for one block of four bytes (`mov r4, sl; b`, 0x2c4). Retail has it at the very end, behind the arithmetic; ours has it at 0x15e. The other
differing bytes are branch and literal pool distances that follow from it (two short branches at 0xf0 and 0x106 become `bne` over `b`).

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 13 | attempt 10, but one `current` pointer for both records and one shared return for both empty cases, inside the first test, reached by `goto` from the second | 728 | 121 |
| **14** | the same with the shared return inside the second test and the `goto` in the first | 728 | 115 |
| 15 | as 14, the `maxHeight` test in an inline bool helper: operands of two compares exchanged, same block order | 728 | 117 |
| 16 | as 14, the plane test written as three comparisons instead of `operator!=`: other block order | 748 | 440 |

**Why the shared return works.** The early-return prediction (61% against) applies to every edge into a block that only leads to the return block, unless that
block stands directly in front of it. With nested `if`s the shared return stands there, so the test of the result was 50 to 50 (attempts 8 and 9).
Inside one of the tests it is predicted on both edges. An `||` condition goes through a bool temporary first, and its second operand
stays at 50 to 50. The difference between 13 and 14 is only the turn in which reload hands out r2 and r3.

**What the last block needs (derived from the bbro dump).** Cold blocks are laid out in the order in which their traces are found. In ours the block has frequency
2844, the arithmetic 948, so the block comes first. The arithmetic would be found first if the test of `unknown200` ended a trace in the second round. That
needs at least 2000 for that test, so a main path of at least 4000 (ours 3792), with the arithmetic itself still below 2000. The main path is
0.62 (surface test: early return, unequal constant, call) times 0.61 (result test). Without the call heuristic on the surface test it would be 0.80 times 0.61 =
4885, which fits. The heuristic cancels out if the shared return block also contains a call when the probabilities are set, for example a small function that is
inlined later. That function was not found; a getter that returns the position by value is inlined early (checked with an unrelated snippet).

The sister game's matched version of this function (gangstar-wch, `PhysicAttributes::GetHeight(const vector3d&, int, bool)`) has `__builtin_expect` on the
same surface test, so the test is also more probable there than the plain source gives. By the same calculation it would give 0.99 times 0.61, which also fits. It was
not compiled here, because no Miami note establishes `__builtin_expect` for this function.

Attempts so far: 16 (4 in this visit).

## Round 31 (r31-w1): attempts 17 and 18, no better form

The saved source stays attempt 14 (728 bytes, 115 different; compiled again unchanged in the present unit with the same result).

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 17 | as 14, `s_currentUsed += 4` in an inline function | 728 | 115, the same bytes as 14 |
| 18 | as 14, `s_currentUsed += 4` in the constructor of a local object that lives around the inner `GetHeight` call | 748 | 425 |

**A way to remove the call heuristic.** Constructors and destructors contain a label at their end that is not removed when they are inlined.
A block that has a statement in front of an inlined constructor and a call after it therefore stays split in two while the probabilities
are set, and the call heuristic, which looks only at the first block, does not apply. In attempt 18 the surface test has 80 percent and
the main path 4885, as asked for in round 30.

**The estimate of round 30 is wrong.** A main path of 4000 or more is not enough. The two successors of the plane test in X, the test in Y
and the test of `unknown200`, always have half the main path each, so both pass the limit of 2000 at the same time. Block
reordering then continues with the test in Y, because it already follows in the chain. Retail continues with `unknown200`. That needs the
edge to `unknown200` to be more probable than 50 percent, or its block to be at least a tenth colder than the test in Y, or the tests
in Y and Z to stand later in the chain before the reordering. Float comparisons have no opcode prediction, so
the form of `operator!=` alone does not change the first two.

Next: a form that moves the tests in Y and Z to the end of the chain (for example a second test of the same condition), or one that makes the
`if` around the ground height likelier. Attempts so far: 18 (2 in this visit).

## Round 32 (r32-w1): attempts 19 to 21, no better form

The saved source stays attempt 14 (728 bytes, 115 different; compiled again unchanged with the same result).

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 19 | as 14, `operator!=` written as `!(*this == other)` with an added `operator==` | 732 | 336 |
| 20 | as 14, the ground height in a static function that is inlined late, and an unused `vector3df` in front of the inner call | 740 | 355 |
| 21 | as 20, the scaled position as one `vector3df` in front of the `unknown200` test, and `unknown200` as `unsigned char` | 736 | 294 |

**Conditions for retail's block order.** The block order simulator reproduces attempt 14. A scan of the branch estimates over it finds retail's order only
if all of these hold together (main path = frequency behind the test of the result):

- The surface test takes the empty path with about 19 to 27 percent (ours 37.8). An unused `vector3df` between `s_currentUsed += 4` and the
  call gives 19.9, confirmed in attempts 20 and 21. A less likely empty path at the test of the result works too.
- The test of the plane result is true with about 27 to 39 percent (ours 50).
- The `unknown200` block has that same frequency. Ours always has half the main path, because jump threading merges it
  with the copy of the test, which keeps the frequency of the first comparison (attempts 20 and 21).
- `unknown200` is true with 61 percent or more (ours 50). With 61 the plane test may have 27 to 39, with 72 only 39.

Attempts 20 and 21 reach all of them except the third.

**The arithmetic is probably not a function of its own.** The sister game calls a separate `GetJumpHeight` here, which was the reason for attempts
20 and 21. With a helper, two float comparisons and several sums and products have their operands exchanged. In attempt 14 they all agree with retail.

`if (!flag)` on a `bool` member in such a function leaves an extra exclusive-or (`eors`); a comparison of an `unsigned char` with 0 does not.

Next: a form with the arithmetic in place that meets the four conditions. No natural one is known. Attempts so far: 21 (3 in this visit).

## Round 35 (r35-w6): rebuilt with dumps, no attempt used (21 in total)

Attempt 14 was rebuilt in the present unit: 728 bytes, 115 different, as before. `callees.py`: 45 of 45 calls. The one block at 0x2c4 is still the only real difference.

Tools of the round 35 list, checked against the four conditions of round 32:

- Constructor labels and by-value arguments give only the first condition (attempts 20 and 21).
- Late inlined helpers exchange operands of the float operations (round 32).
- `||` against `&&`, a flag and a negated test were compiled (attempts 12, 15, 16 and 19).
- A redundant test is the only tool left that can lower the frequency of the `unknown200` block, the third condition. `GetNextRandomPos` proved how it acts: the
  block of the removed test is merged with the next one and keeps the higher frequency, and only the blocks behind the next real test
  become colder. A test between the store of the position and the comparison of X, taken with 72 percent, would by hand calculation give 36 percent for the `unknown200`
  block. This alone does not make `unknown200` true with 61 percent, the fourth condition. Two or three inferred devices at once were not compiled.

Next: put these frequencies into the block order simulator before a compile.

## Round 36, 2026-12-25 (r36-w3): redundant test simulated, no attempt used (21 in total), parked

Attempt 14 was rebuilt in the present unit: 728 bytes, 115 different, 45 of 45 calls. The block at the end is the copy `mov r4, sl` that belongs to the
`maxHeight` tests (0x162 in ours, 0x2c4 in retail). The copy that belongs to the plane tests already has its place.

The redundant test proposed in round 35 was put into the block order simulator before a compile. The simulator reproduces attempt 14. The scan varied the surface
test, the test of the result, the first two plane comparisons, the `unknown200` test, the ground comparison and the frequency of the `unknown200` block.

- No case with a colder `unknown200` block alone gives retail's order.
- The smallest sets need three changes together: the `unknown200` block at about 36 percent of the main path, `unknown200` true with 61 percent, and either the surface test at
  19 to 28 percent or the test of the result at 28 percent. The other sets need both of the first two plane comparisons changed (61 and 72 percent, or 72 and 61) and the block at 18 percent.

This confirms the four conditions of round 32 apart from the plane comparison itself, which may stay at 50 percent. A redundant test gives only one of the three
changes, so it was not compiled. Next: one construct that makes the `unknown200` block colder and `unknown200` likelier at the same time.
