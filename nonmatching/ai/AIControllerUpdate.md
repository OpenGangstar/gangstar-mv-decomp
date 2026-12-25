# AIController::update (nonmatching)

- Symbol: `_ZN12AIController6updateEi`
- Address 0x2c8240, retail size 782 (0x30e). No WCH counterpart.
- Flags: standard Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing).
- Externals: `_ZN12AIController8Decision3popEv`, `_ZN12AIController8Decision3topEv`,
  `_ZN12AIController8Decision4pushEPK8Behavior`,
  `_ZNK8Behavior12resolveChildEPK11LevelObjecti`,
  `_ZNK8Behavior5Child15applyTransitionEP11LevelObject`, and `memcpy` (PLT, with
  plt_got from the shared plt.json cache). The Decision struct copy lowers to memcpy.

## Current source result
Compiled size 782 = retail. First diff at +0x12: `mov sb, r1` instead of
`mov fp, r1` (elapsed register). Diff ratio is about 378/379 instructions with
register/scheduling differences. The rest of the control flow is aligned:
- The loop head keeps curDepth in a register in retail (`ldr r0, [r4, r5]`,
  with r5=0x17c, r6=0x184, r7=92).
- The compiled version loads curDepth into r2 before setting up the constants.

## Attempts (6 used, at the limit)
1. First draft. Compiled size was 792. The decision when level==0 was wrong
   (descend must stay 1).
2. Fixed descend semantics with `goto unwind` when resolveChild returns null.
   Size 782, first diff at +0x12. This is the source in
   AIControllerUpdate.cpp.
3. Swapped the copy/non-copy branch order. Output identical to attempt 2.
4. `next = 0; if (canEnter) next = behavior; while (next && curDepth < 2)`.
   Elapsed then went to fp, which matches retail, but the size grew to 800.
5. Attempt 4 with the `if (!next) break` restored. Size still differed.
6. The form of attempt 6 (its patch is now part of `AIControllerUpdateAttempt8.patch`)
   (unit tu-ai-controller, standard flags). Plain loops without goto:
   `while (next && subStackIndex < 2)` outside and `while (next && level <= 10)`
   inside, with `next = child ? child->behavior : 0`. Size 776 against 782, 375
   instructions against 378, non_reloc_diff 640. The other 14 functions stay clean.

Attempt 6 has retail's elapsed register (fp), keeps curDepth in r0 across the outer
back edge, and gets the `level <= 10` flag that retail holds in r3 from partial
redundancy elimination, so the loop shapes are probably the original ones. Most of
its byte differences are r5 and r6 exchanged (the 0x17c and 0x184 offsets).

## Untested ideas
- The copy loop: retail keeps the count in a stack slot and copies it to r8 before
  the decrement, and after a failed canExit it restores r8 from the slot. Attempt 6
  computes `level - 1` straight into the slot.
- The final swap: retail loads stacks (+0x180) before subStacks (+0x184), attempt 6
  the other way round.
- The compare of the root behavior: retail has the stack entry in r3 as a temporary,
  attempt 6 gives it sl, which `next` occupies in retail.

Free recheck 2026-12-25 (not counted), `AIController::update` (0x2c8240): `AIControllerUpdate.cpp` in today's `tu-ai-controller`: 782/782, 666 differing bytes.

## Round 29 (r29-w2; 2 attempts, total 8)

`AIControllerUpdateAttempt8.patch` is now the best form (780 / 782, 172 differing, 315 of 378 instructions alike). It applies to today's
`src/game/ai/AIController.cpp` and replaces the patch of attempt 6, which it contains.

- Attempt 7: attempt 6 with `--level` at the top of the copy loop and `++level` before the `break`, and the swap written as
  `previous = stacks; stacks = subStacks; subStacks = previous`. 776 / 782. The swap is now exact.
- Attempt 8: the two stack entries that are compared with `next` are locals (`root`, `current`), and the first count is a local. GCC puts a
  variable last in a comparison with a member, and the equality then replaces `next` by the entry. With two variables the order stays, `next`
  keeps one register (sl) and most registers of the function become right.

What is left:

1. The exit of the copy loop. Retail sets the level (r8), the last behavior (r9 = 0) and the loop copy (sp+4) before the first test, and a failed
   `canExit()` goes through the test of `level != 0` again. In every form so far GCC knows that the level is positive there and threads the jump.
2. The final `++subStackIndex` for a missing child uses the value loaded at the top of the block (r3) when the level is not positive. Ours loads it again.
   Retail therefore has a partial redundancy elimination there that ours does not get.
3. r5 and r6 are exchanged, probably as a result of point 2 (one use of the 0x17c constant differs).
4. `count > level` in the second drop loop has its operands the other way round.

## Round 30 (r30-w5; 6 attempts, total 14)

All forms start from `AIControllerUpdateAttempt8.patch`, which stays the saved form. None of the new ones is better as a whole.

| Attempt | Change | Size | Differing instructions |
|---|---|---|---|
| 8 (rebuilt, not counted) | | 780 | 72 |
| 9 | copy loop as `for (level = count; level > 0; --level)` on `states[level - 1]`, `break` on a failed `canExit()` | 770 | 71 |
| 10 | copy loop as `for (int i = count - 1; i >= 0; --i)`, with `level = i` after a successful `canExit()` | 770 | 68 |
| 11 | form 10 with `--i, --level` in the loop header | 774 | 70 |
| 12 | form 9, `if (next && level != 0)` after the loop, and an inline `isRunning(next)` with `return other == behavior` | 796 | 82 |
| 13 | form 10, and `isRunning(next)` with separate `return true` and `return false` | 816 | 269 |
| 14 | form 10, and both loops that leave behaviors in one inline member `leaveStates(level)` | 810 | 208 |

Causes of the points above:

1. Exit of the copy loop. Value range propagation threads a failed `canExit()` past `level != 0` because the test `level > 0` tells it the range of the level.
   A signed `i >= 0` on `i = level - 1` tells it nothing about `level`. Form 10 therefore has the join of retail, with the zero block behind it. But retail
   tests `level > 0` in the code and keeps the old level in sp+4, and form 10 tests `i`. A form is needed that has the test on the level and still gives no range.
   In form 12 `next` is not known to be nonzero there, so its test stays.
2. The missing load merge at the last `++subStackIndex`. Partial redundancy elimination does merge it in form 13, and does not in forms 8 to 12. The dumps
   differ in one relevant point: the edge from the `level <= 0` block has frequency 8 in forms 8 to 12 and 13 in form 13. That agrees with a limit of 10
   (10000 / 1000), below which GCC treats an edge as cold. The block before the last search loop has frequency 96 now and needs at least 121.
3. r5 and r6 are right in form 14, so they do follow from the frequencies.

Forms 13 (frequency 164) and 14 (833, because the helper is inlined after the profile) go too far: block reordering then moves the root test and
the end of the outer loop. Retail should lie between 121 and 164 for that block. In terms of the present graph, the branch to the first
leaving loop (`next != current`, 85% now) would have to be between about 50% and 67%.

Next step: find a natural form for point 2 in that window first, then the copy loop.

## Round 32 (2026-12-25, r32-w6): no new attempt, 14 in total, parked

Form 8 was rebuilt unchanged with dumps (780 / 782, 172 bytes differ). The block before the last search loop has frequency 96 and the branch `next != current` 85%, as
noted above. No form with a reason for another estimate was found, so nothing was compiled. One technique that is new and not tried here: a condition written
as two separate tests (`if (x) ... if (!x) ...`) is threaded to the same code but changes the block frequencies (see
`docs/matches/CarSounds-UpdateOnEngineSounds-research.md`).


## Round 33 (r33-w6; 6 attempts, total 20), parked

`AIControllerUpdateAttempt20.patch` is the best form now: 782 / 782 bytes, 49 differing. It applies to today's `src/game/ai/AIController.cpp`. The
call targets of forms 8, 18 and 20 agree with retail (13 calls). Form 8 was rebuilt unchanged first (780 bytes, 172 differing).

| Attempt | Change | Size | Differing bytes | Result |
|---|---|---|---|---|
| 15 | form 8 with an object that has an empty inline constructor before `if (level != 0)` | 780 | 175 | the exits of the copy loop join in front of the test, as in retail |
| 16 | 15 without the `count` local, and the last search loop as `if (level > 0) do ... while (level > 0 && !child)` | 780 | 141 | the load at the last `++subStackIndex` is merged, `count > level` has retail's operand order, the entry of the copy loop is right |
| 17 | 16 with a second counter `running`, `level = running - 1` | 780 | 136 | the copy of the old level is made before the test of the loop |
| 18 | 17 with `--running`, and `level = running + 1` before the `break` | 776 | 129 | the old and new level are exchanged between r8 and the stack |
| 19 | 18 with the copy loop as `if` and `do ... while` | 786 | 139 | the copies are right, the exits of the loop are placed differently |
| 20 | 18 with `running` declared before `level`, and `if (!child) { ++level; break; }` in the second loop | 782 | 49 | the copy loop is exact apart from r5 and r6 |

Causes that the dumps show (no match proves them yet):

- The label of an inlined constructor keeps `level != 0` in a block of its own, so the failed `canExit()` is no longer threaded past it. The object
  (`ResumeScope` in the patch) is inferred from this effect only.
- The first level test of the last search loop as a separate `if` is estimated at 73% instead of 91.7%. The edge for a level of zero or less then has
  frequency 26, above the limit of 10, and partial redundancy elimination merges the load. The frequency window of 121 to 164 from round 30 is not needed.
- With `running` declared first, the PHI at the head of the copy loop belongs to `running` and not to `level`. The copies then go on both edges.
  A PHI argument of another variable gets its copy before the loop test instead (form 17).

What is left in form 20:

1. r5 and r6 (0x17c and 0x184) are exchanged. The two constants have almost the same allocation cost: 17256 against 18412 in form 17.
2. The block `ldr r3, [r4, r5]; b` of the last search loop (frequency 703 in form 17) is placed before the `++level` block for a missing child (159).
   Retail has them the other way round, so the last loop is probably estimated to run much less often.
3. `mov r8, r1` and `mov sb, r1` at 0x5c are exchanged.
4. The `break` for a missing child made two things worse: the registers at 0xe0 to 0xf0 and the operands of the first `count > level` (0x218). Both are right in
   forms 16 and 17, which have `next = child ? child->behavior : 0`.

Next step: form 20 with the second loop of form 17 (not compiled; it should leave points 1 to 3), then a form of the last search loop with a lower estimate.
