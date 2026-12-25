# SpawnPoint::_getCopMetatype(int) const (0x32c568, 164 bytes)

Update 2026-12-26: matched (round 37, r37-w5, attempts 10 to 13, 13 in total). `_ZNK10SpawnPoint15_getCopMetatypeEi` (0x32c568, 164 bytes) stands in
`src/game/world/SpawnPoint.cpp`; the whole unit `tu-spawn-point` is EXACT.

| Attempt | Change to the saved form | Size | Differing |
| --- | --- | ---: | ---: |
| 10 | case 3 jumps into the random block of the default case | 164 | 105 |
| 11 | form 10 with the random number stored in `result` first | 164 | 105, same as form 10 |
| 12 | saved form with an empty late call in the "not 8" arm of case 3 and of the default case | 164 | 0, but `CreateAllSpawnInstances` changes |
| 13 | form 12 with one `kind` variable for all cases | 164 | 0, unit exact |

## Causes

- **Block order.** Only two estimates were wrong: `kind == 8` in case 3 (7.3%, needs 16.1%) and in the default case (79.2%, needs 90.3%). The 16.1% and 90.3%
  of the other tests are right as they are. Both wrong values contain the call estimate of `rand` (29%). It disappears if the other arm starts with a call too.
  The ranges in the notes below are not the whole set: 16.1% in all three cases with `kind == 3` at 90.3% also gives retail's order.
- **Two copies of the random block.** Form 10 shares the block in the source and gets the same estimates and the right block order. But the block with 0x5a then has one
  predecessor, and if-conversion moves the constant in front of the branch. In retail two copies existed at that point and were merged later. In form 11 the
  random value still gets a register of its own, because it is not an argument of the PHI of `result`.
- **Declaration numbers.** The PHI order of `CreateAllSpawnInstances` follows the declaration numbers. Four `kind` variables shift them to a wrong place; one variable does not.
- The inlined helper uses one clone number, so the local name of the `_M_fill_insert_aux` clone in the config ends in `.clone.7` now. Its retail name is unchanged.

**Inferred source.** `SpawnPointTrace` and the two `trace` calls are inferred from the block order only; retail holds no trace of them. The original probably had something else
there that was empty in the release build. Form 10 was the natural alternative and does not match.

Everything below is the research before the match. Its source file was removed.

Source: `SpawnPointGetCopMetatype.cpp`, measured in `tu-spawn-point`.

Best result: 160 code bytes against 160, 15 normalized lines, all of them block placement.
The compare order, the four copies of the spawn-constant load and the shared random block
match. Retail keeps the shared `kind == 5 ? 0x3b : -1` tail in the level 3 block and puts the
return after the random block; here the tail is in the level 5 block and the return after
`0x3d`.

| Form | Code bytes | Normalized diff lines |
| --- | --- | --- |
| early returns in each case, `return -1` at the end | 168 | 26 |
| `result = -1`, else-if chain in each case (kept) | 160 | 15 |
| early return for the random pair only | 164 | 25 |
| kept form with the cases in the order 5, 4, 3, default | 160 | 15 |
| early returns with an explicit `else return -1` | 176 | 27 |
| `result` assigned in every branch | 176 | 27 |

## Round 21 diagnosis

Retail keeps the shared `kind == 5` tail after the case 3 block and the return after the random block. Changing
one or two branch probabilities in the bbro simulator did not give retail's order, so the cause is probably
the order of the predecessor edges and not the predictions. No form was found.

Free recheck 2026-12-25 (not counted): `SpawnPointGetCopMetatype.cpp` in today's `SpawnPoint.cpp`: 164/164, 56 differing bytes.

## Round 29 (2026-12-25): no form compiled, attempts so far: 6

The saved form was rebuilt unchanged with dumps and the block reordering simulated with changed branch probabilities (several at once,
with the switch frequencies kept at 25% each). Retail's order can be reached with the block graph of the saved form, so the earlier
guess about predecessor order is not needed. It takes these changes together:

- `kind == 3` must be taken far less often than the 90% here: about 44% (opcode with the constant return heuristic) or 50 to 61%.
  The 90% comes from the negative return heuristic: `-1` has a direct edge from the `kind == 5` test in each case.
- `kind == 8` in cases 4 and 5: 44%, 50% or 61% fit together with those values; the 16% of the saved form fits only with 61%.
- `kind == 5`: 28%, 44% or 38%. The default case keeps `kind == 8` at 79%, so its `-1` must still be a direct edge.

So the `-1` of the default case is predicted as a negative return and the `-1` of cases 3, 4 and 5 is not. One shared
`return kind == 5 ? 0x3b : -1;` after the switch gives the second half of that, but the simulation puts the return behind the
`-1` block then (probabilities 16% and 28%). No source form is known that gives all of these values.

## Round 30 (r30-w5): attempts 7 and 8, still nonmatching

| Form | Change | Result |
| --- | --- | --- |
| 7 | kept form with an object of the whole function that has an empty destructor (this matched `SpawnZone::HasFreeSlot`) | 164, 37 code lines differ; only `rand() & 1` changes, from 39% to 50% |
| 8 | `else result = kind == 5 ? 0x3b : -1;` in cases 3, 4 and 5 | 168; the negative return prediction of these three `-1` is gone |

Form 8 explains one of the needed changes. The PHI of a conditional expression that is assigned to `result` is not merged into the return PHI before
the profile, because the copy is still there. The return PHI then has a variable for it, and `-1` is not predicted. `kind == 3` falls from
90% to 19.9% (opcode with early return), and the `kind == 5` tail goes behind case 3 as in retail. The return still goes behind the `-1`,
and case default gets a `-1` of its own.

What is left: `kind == 3` and `kind == 8` need about 44%, which is opcode with the constant return prediction. GCC gives that only when the constant
has a block of its own at that time, as `0x3c` has in the default case. In the other cases the empty block is removed, because the other
arm does not go to the same PHI. No natural form that keeps these blocks is known. Attempts: 8 in total.

## Round 31 (r31-w5): attempt 9, still nonmatching, 9 in total

Forms 6 (saved) and 8 were rebuilt unchanged: 164 bytes with 56 differing, and 168 with 94.

| Form | Change | Result |
| --- | --- | --- |
| 9 | form 8 with an inline accessor `getSpawnKind()` for `s_metatypesSpawnCst[...]->kind`, called at each test | 168, 94 differing, identical to form 8 |

The early inliner takes the accessor at all 11 places before the profile pass, so it changes no probability.

The simulation was repeated on the graph of the saved form with the switch cases fixed at 25% each. Retail's order comes out for a whole family:

- `kind == 8` in case 3 at 28%, and in cases 4 and 5 at 48.8% (32% to 38% also work);
- `kind == 3` at 48.8% (38% also works; best range 44% to 61%);
- `kind == 5` between 20% and 44%;
- `kind == 8` in the default case at 72% or more, mostly 90%.

48.8% is the opcode heuristic (28%) combined with the call heuristic (71%). These are the values when each following test begins with a call. That
would fit an accessor that is still a call in the profile pass and is inlined afterwards. Such an accessor needs a call of its own or about 12
instructions, and nothing in the listing shows one. Separate `if` statements without `else` are ruled out: after threading they give `kind == 5` 64% to 100%.

`-fno-early-inlining` is ruled out as a unit flag: it changes 15 of the 52 selected functions of `tu-spawn-point`.

Next step: a source form in which the test after each failed compare starts with a call in the profile pass.

## Round 32 (r32-w4): no form compiled, 9 in total

The two effects found in this round were checked against the required values. A test that is removed after the profile pass only lowers the
frequency of the blocks behind it; it does not change the 48.8% that `kind == 8` and `kind == 3` need. An `int` accessor for the kind that is still a
call in the profile pass would give 28% for `kind == 8` in case 3, 48.8% in cases 4 and 5 and for `kind == 3`, and 28% for `kind == 5`, which all
fit. It would also give 28% for `kind == 8` in the default case, where at least 72% is needed. The early inliner only leaves such a call if the
accessor makes the caller larger, and no accessor of that size is known here.

## Round 33 (r33-w3): saved form rebuilt with dumps, no new form, 9 in total

164 of 164 bytes, 56 differ. The block-layout simulator reproduces the real order from the dump's frequencies, so it was used to search for all estimates that give retail's order
(switch edges at 25 percent each). The family is wider than the notes above say:

- case 3, `kind == 8`: 28 to 49 percent (7.3 now)
- cases 4 and 5, `kind == 8`: 38 to 50 percent with any `kind == 3` from 14 to 79 and `kind == 5` from 14 to 44; or 16 to 20 percent if `kind == 3` is 38 to 79 (16.1 now)
- default, `kind == 8`: at least about 86 to 90 percent (79.2 now); `kind == 3` there is free

Return estimates belong to the block at the source end of the edge into the return. If case 3 and the default share the block with the random choice, that block has two predecessors
and the call estimate disappears: the default gets 90.3 percent, which fits (the 28 percent named in round 32 is wrong, because -1 is still a direct negative return). Case 3 then gets
28 percent, or 16 if 0x3d still counts as a constant return.

Tools of ROUND33.md: a late helper that returns the kind would remove the opcode estimate, but it needs more than 13 counted instructions and form 9 was inlined early. Separate blocks
for 0x5b and 0x5c would give 44 percent for cases 4 and 5 and also fit, but GCC removes empty blocks before the profile pass. Redundant tests, equal cases and `||` against `&&`
do not change the direct return edges. Next step: a source form that shares the random block between case 3 and the default without a constant return for 0x3d.

Call targets of the saved form checked against retail on 2026-12-25: 1 of 1 agree.

## Round 34 (r34-w3): saved form rebuilt with dumps, no new form, 9 in total

164 of 164 bytes, 56 differ, and the call target agrees. The profile dump gives the reason for each estimate:

| Test | Estimate | Made of |
| --- | --- | --- |
| case 3, `kind == 8` | 7.3% | opcode 28, call 29, constant return 33 |
| cases 4 and 5, `kind == 8` | 16.1% | opcode 28, constant return 33 |
| `kind == 3` in cases 3, 4 and 5 | 90.3% | opcode 28, negative return 96 |
| `kind == 5`, and `kind == 3` in the default | 44.1% | opcode 28, constant return 67 |
| default, `kind == 8` | 79.2% | opcode 28, call 29, negative return 96 |

A constant that reaches the return PHI directly from a block counts against the way into that block; if it has a block of its own, it counts against the
test itself. Worked out from this table, not compiled:

- One nested `?:` per case leaves only the opcode estimate, 28% for every test. That is outside both ranges of round 33 for cases 4 and 5.
- `kind == 5` with a separate block for `-1` gives `kind == 3` the wanted 44%, but puts the negative return on `kind == 5`, about 90%. The block
  with 0x3b would then follow in line, and retail has it out of line.
- One shared tail for `kind == 5` keeps the negative return estimate on all three `kind == 3` tests.

Tools of ROUND34.md: helpers with one early inlining change nothing (form 9), an accessor with `> 0` does not fit a comparison with 8, 3 and 5, and the switch
already has four edges with 25% each. A test of a static that is never written was not used. Next step as in round 33.

## Round 35 (r35-w2): saved form rebuilt with dumps, no new form, 9 in total

164 of 164 bytes, 56 differ, and the call target agrees.

Why no form is justified, worked out from the profile dump and the ranges of round 33 (nothing here was compiled):

- For `kind == 8` in cases 4 and 5 retail needs 38 to 50 percent, or 16 to 20 percent together with `kind == 3` at 38 to 79. The comparison gives 28 percent, and the return estimates
  change that to 16.1 (constant goes straight to the return), 44.1 (constant in a block of its own) or 90.3 (`-1` straight to the return on the other side).
- 44.1 needs the other arm of the same test to go to the same join. That holds for the last test of a chain only. In cases 4 and 5 the other arm of `kind == 8` is the
  test for 3, and the other arm of `kind == 3` is the test for 5, and retail has the tests in this order. So neither can get 44.1.
- `result == -1 && kind == 5` behind the chain makes the arm of `kind == 3` go to the join, but that join is no longer the return, so the constant estimate disappears and 28 is left.
- An early return in the other arm would give 37.8, just outside the range, and the other arm is a test and not a return.

The findings about SSA names and stack slots do not apply: the function has no spilled value. Next step as in round 33.

## Round 36 (r36-w5): saved form rebuilt with dumps, no new form, 9 in total

164 of 164 bytes, 56 differ. The member that was called `metatype` in the saved source is `spawnGroup` (+44) in today's class.

- A conversion that keeps an otherwise empty block alive (found in `Character::getClosestVehicleFrom`) does not help here. The blocks of `0x5b`, `0x5c`, `0xbe` and `0xbf` only hold constants,
  and GCC folds a converted constant before the profile pass.
- A result that stays in memory would keep these blocks, but then the return has no constants to predict from. Case default needs at least 86 percent for `kind == 8`, which only the negative return estimate gives.
- A `switch` on the kind in a helper (33 percent for each case, found in `SpawnZone::spawn`) does not fit. Retail compares with 8, 3 and 5 in this order, and GCC compares switch cases in the order of a search tree.

No form was justified. Next step as in round 33.
