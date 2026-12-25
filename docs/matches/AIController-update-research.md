# AIController::update (nonmatching)

Update 2026-12-26: matched (round 37, r37-w5, attempt 26, 26 in total). `_ZN12AIController6updateEi` (0x2c8240, 782 bytes) stands in `src/game/ai/AIController.cpp`;
the whole unit `tu-ai-controller` is EXACT. Form 26 is form 23 with two changes, both calculated before the compile:

- the missing-child arm of the second loop holds an empty late call (`if (child) next = child->behavior; else { trace(...); next = 0; }`);
- the last search loop ends with `if (level <= 0) break; if (!child) continue; trace(...); break;`.

## Causes

Rounds 35 and 36 found that the block order and the r5/r6 balance contradict each other. That holds only as long as the missing-child block of the second loop (`++level`) has frequency 159.
With F for the frequencies, two conditions are needed:

- Registers: subStackIndex (0x17c) needs at least as much weight as subStacks (0x184). That is F(latch of the second loop) + F(back edge of the last loop) + 2 x F(end of the outer
  body) >= F(head of the second loop) + F(head of the last loop). A smaller missing-child block raises the latch.
- Order: F(second `subStackIndex` store, 26) < F(back edge of the last loop) < F(missing-child block).

| Estimate | Form 23 | Form 26 | Made of |
| --- | ---: | ---: | --- |
| second loop, no child | 15% (159) | 6.7% (71) | pointer 15, call 29 |
| last loop, level above 0 | 90.9%, joined | 95.5% | loop exit |
| last loop, no child, goes on | joined | 30.2% (28) | pointer 15, call 71 on the other side |

The balance goes from -7 to +2. A test whose arm is a `continue` gets no loop exit estimate, so the child test keeps the pointer estimate. The compare at 0x218 followed without a change of its own.
The simulator reproduces form 23 only if the edge with probability 0 from the block at 0x26c to the reload behind it is added by hand; the dump parser drops it.

**Inferred source.** `AIControllerTrace` with its two `trace` calls and `ResumeScope` (an empty constructor, from form 15) are inferred from the branch estimates and the block order only;
retail holds no trace of them. The original probably had something else there that was empty in the release build.

Everything below is the research before the match. Its sources and patches were removed.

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

Attempt 20 was the best form of this round: 782 / 782 bytes, 49 differing (its patch was replaced by `AIControllerUpdateAttempt23.patch` in round 34). It applies to today's `src/game/ai/AIController.cpp`. The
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

## Round 34 (r34-w2; 3 attempts, total 23), parked

`AIControllerUpdateAttempt23.patch` is the best form now: 782 / 782 bytes, 40 differing. It replaces the patch of attempt 20 and applies to today's
`src/game/ai/AIController.cpp`. Its 13 call targets agree with retail. Form 20 was rebuilt unchanged first (782, 49 differing).

| Attempt | Change | Size | Differing bytes | Result |
|---|---|---|---|---|
| 21 | form 20 with `next = child ? child->behavior : 0; ++level;` in the second loop | 782 | 42 | the registers at 0xe0 to 0xf0 are right; the compare at 0x218 is still swapped |
| 22 | 21 with `child` declared before `running` and `level`, and the last search loop as `do ... while (--level > 0 && !child)` | 782 | 60 | 0x5c and the compare at 0x218 are right, and the `++level` block for a missing child comes before the back edge block, as in retail. Both now stand behind the blocks 0x26c to 0x27e |
| 23 | 22 with the last loop as `for (;;) { ...; --level; if (level > 0 && !child) continue; break; }` | 782 | 40 | same code and frequencies as a plain `do ... while (level > 0 && !child)`; 0x5c is right, the compare at 0x218 is swapped again |

Form 22 has only two causes left, form 23 has three. Form 22 is form 23 with the `for (;;)` loop replaced by the `do ... while (--level > 0 && !child)` above.

Causes that the dumps show (no match proves them yet):

- 0x5c: the copies of `level` and `child` follow the PHI order. `child` has to be declared before `level`.
- 0x218: the header of the second drop loop and its latch are merged by crossjumping, which accepts a swapped condition, and the copy of the header
  survives. The header compares the version of `level` made by vrp1 (228 in form 21) with a version of the count that the loop header copy takes from the
  released names (234; the names before and after it were 148 and 216). A shift of that list by one name gives retail's order, so this is a side effect
  of other changes and not a cause of its own.
- Block order at 0x262 to 0x27e: retail needs back edge block < `++level` block (159) and back edge block > the exit block 0x26c and the block 0x276.
  A plain `level > 0 && !child` gives 703 for the back edge. `--level > 0 && !child` is evaluated through a joined bool that is threaded later. That gives 85,
  but the exit block 0x26c then has 209 (27% of 773). It has to be below 85, so `level > 0` must be estimated at about 90% or more there.
- r5 and r6: IRA orders the two constants by reference frequency, not by cost. With the frequencies of the optimized dump divided by 10 (at least 1 each),
  0x184 has 2303 and 0x17c has 2296 in form 21, and 2306 against 2305 in form 20. 0x17c must be equal or higher; on a tie the allocno number
  should favour it. The differences come from the second loop (1059 against 900 or 966), the last loop (773 against 703, or 85 in form 22) and the two
  references at 0x24c and 0x252 (82 each). Form 20 misses the tie by one unit.
- `continue` in the last loop has no effect: the array bound of `states` gives a guess of 10 iterations, which comes before the `continue` estimate.

Next step: a last loop whose level test is estimated at 90% or more while the child test is still joined and threaded (block order), then the frequency
balance of 0x17c. Form 20's `break` for the missing child brings the balance to one unit but lowers the `++level` block to about 48.

## Round 35 (r35-w8; no new attempt, 23 in total), parked

Form 23 was rebuilt unchanged with dumps (782 / 782, 40 differing). The block order simulator reproduces it. Three causes are left, as noted in round 34. New: what the first two need, in numbers.

**Block order at 0x262 to 0x27e.** With H the frequency of the last search loop's body, E the exit for a level of zero, B the back edge block and X = 159 the `++level` block, the simulator gives retail's order for
H = 773, a level test passed at 90.9% and a missing child at 15% (B = 105, E = 70). At a missing child of 50% the back edge block goes in line, so 15 to about 30% is needed. This is the plain pointer estimate:
the child test must not get the loop exit estimate. How GCC 4.4 decides that:

- One exit test (`level > 0 && !child` is folded into one condition) gets 90.9% from the bound of `states`. This is why `continue` changed nothing in form 23.
- Two separate exits lose the bound and get the loop exit estimate, 4.5% each. A block that is estimated as `continue` is skipped there, so `if (!child) continue; break;` behind a separate
  `if (level <= 0) break;` leaves the pointer estimate of 15%. But then the loop runs only 81 times, B is 11, and the block 0x276 (26) comes before it.
- So the estimate of 15% has to sit inside a joined 0/1 value whose test keeps the loop exit estimate, with the level test outside of it.

**r5 and r6.** The difference of the two reference counts (0x17c minus 0x184) in form 23 is -7. It consists of -16 (the load at 0x6e against the one at 0xf6 in the second loop, 1059 and 900), -7 (0x224 against the back edge
block, 773 and 703) and +16 (the two references at 0x24c and 0x252). It has to be 0 or more. The block order above lowers the back edge block to about 105, which makes the difference about -67. Lower counts for the whole
last loop would keep it at -7, but then the block order is wrong. So the two points contradict each other in the present shape of the function, and one more use of 0x17c or one less of 0x184 with a weight of 60 or more must exist in retail's
trees. The listing has no such instruction, so it would have to be a reference that disappears after the register allocation.

Tools checked: a redundant or split test and a joined bool for the level (changes E, not the balance), `continue` and separate exits (above), a named bool with two uses for the child (50%, wrong side), an `int` compared with 0 (73%, E too large),
an early return or a late inlined search helper (both exits get the loop exit estimate again). None of them satisfies both points, so nothing was compiled.

Next step: find the missing weight of 60 first, for example with the reload dump of 0x224 to 0x26a. Without it no estimate for the last loop can be right.

## Round 36 (r36-w5; 2 attempts, total 25), parked

Form 23 was rebuilt unchanged with dumps first (782 / 782, 40 differing). It stays the saved form.

| Attempt | Change | Size | Differing bytes | Result |
|---|---|---|---|---|
| 24 | form 23 with `if (!child) break;` after `++level` in the second loop, and the last loop as `do { ...; --level; if (level <= 0) break; } while (!child)` | 798 | 658 | the header of the second loop is not copied, and the flag for `level <= 10` is gone |
| 25 | 24 with the second loop as `if (next && level <= 10) do { ... } while (next && level <= 10)`, and the last loop as `while (level > 0) { ...; --level; if (!child) continue; break; }` | 814 | 660 | the flag is back; `--level` is moved behind the test of the child, and the row address (`subStackIndex * 92`) is computed on each edge |

The idea: the two missing causes (block order and the balance of r5 and r6) contradict each other only at the present scale. All frequencies of the outer loop are scaled by the number of iterations of the second
loop. With 96 for the outer body, the exit of the last loop is either cold (below 10) or larger than the back edge block. With about 230 there is room for both, and the block of the last `++subStackIndex` then adds enough weight
to 0x17c. A second exit in the second loop does raise the scale: 198 in form 24 and 378 in form 25.

Why it fails:

- The extra exit changes the code of the second loop. Retail has the header copy with one joined condition (`next` and the flag), which needs one exit, as in form 23.
- In the last loop, `continue` behind `--level` gives the estimate of 15% that round 35 asked for, but then GCC tests the child before the level and moves the decrement. Retail tests the level first.
- The two references 0x6e and 0xf6 get further apart (1059 and 774 in form 25), not closer.

Next step: something other than the second loop's exits that raises the scale of the outer loop from 96 to more than 220, with the loops of form 23.
