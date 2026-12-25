# SpawnZone::spawn(const SpawnPointInfo&) research

Update 2026-12-25: matched (round 36, r36-w5, attempt 33 in total, the first of this visit). `_ZN9SpawnZone5spawnERK14SpawnPointInfo`
(0x32d9c0, 908 bytes) stands in `src/game/world/SpawnPoint.cpp`; the whole unit `tu-spawn-point` is EXACT. The text below is history.

Form 33 is form 32 with two changes, both calculated before the compile:

- The lock test is a `switch` inside `isLocked(unsigned int)`, called behind `if (kind == 17)`, with `if (locked) return;` after it. `isLocked` is still
  a call when the branches are predicted, so `kind == 17` gets 13.7 percent (opcode and call) and the two achievement blocks 84 each. With the `switch`
  in place (form 32) they got about 170. The edge from an achievement block to the level test was then above a tenth of the entry frequency, and block
  reordering copied that test behind it. That was the extra `cmp r7, #0; beq`; the type of the parameter was not the cause.
- `if (level == 0 && isCop(candidate))` instead of two nested tests. The joined condition contains a call, goes through a temporary bool and is tested
  at 50 percent. `getSpawnObject` falls from 1599 to 1025 of 10000, the join behind the loop from 481 to 468, the spawning part from 139 to 136
  and the vehicle block from 70 to 68. The scene-node offset then costs less than the rotation, as retail's r7 and sl need.
  The level test keeps its 29 percent, so the block order does not change.

The entry frequency is 509. The block order simulator accepts it because the achievement blocks (84) are now heavier than the null vehicle block (76).

Inferred, without a trace in the code: the `while` that runs once, the unsigned copy of the metatype and the empty constructors `target` and `origin`.

## History

Inactive source for `_ZN9SpawnZone5spawnERK14SpawnPointInfo` (0x32d9c0). No credit at that time.
Measured in the `tu-spawn-point` unit with `-fstack-protector`.

Kept source: 906 bytes against 904, 51 normalized lines. Block order, calls, the stack frame and the
registers of the metatype loop agree.

## Attempts (6)

1. One loop with `continue` for a missing object: 912 bytes, 401 lines.
2. The spawning part inside `if (object)`, wanted level read through an accessor: 860 bytes,
   168 lines. The accessor gives retail's `cmp cops, level` operand order.
3. The list length clamped twice with `if` statements into two variables, early return for an
   empty list: 910 bytes, 199 lines. This gives retail's duplicated 64-entry setup.
4. Branch hint on `kind == 3` (retail keeps that block inline): 904 bytes, 141 lines.
5. A guard block in place of the early return: identical bytes to 4.
6. **Kept:** branch hint on the guard, which keeps the GOT base in r8 throughout: 51 lines.

## Remaining differences

- Retail compares `i` with the list length in that operand order (`cmp r4, r9`); this source
  compares the length with `i`.
- After the loop retail keeps `&info.rotation` in r7 and the scene-node offset in r10, and it loads
  the physics object and surface before the triangle.
- The two 64-entry setup blocks use different scratch registers. Retail also reloads the length 64
  for memcpy.

## Next hypothesis

Give memcpy its own clamped length and give the loop the separately computed one, so that the loop
bound gets a later SSA version than `i`.

Free recheck 2026-12-25 (not counted): `SpawnZoneSpawn.cpp` in today's `SpawnPoint.cpp`: 910/908, 643 differing bytes.

## Round 29 (r29-w7, 4 attempts, 10 in total)

The saved source now uses the names of today's unit. The zone tests the inherited `type` at +40, not the member at +72; with that corrected and
nothing else changed the old form is a declaration fix and not an attempt.

| Attempt | Form | Size | Result |
|---|---|---|---|
| 7 | both clamps through an inline `min_`, `physics` in a local before `Init` | 912 | the compares of `i` and the length have retail's operand order (the inlined helper gives the length a later SSA version) |
| 8 (kept) | also the two achievement tests in an inline helper that returns bool | 908 | the block order is retail's everywhere |
| 9 | also the police test as a nested `if` | 908 | the achievement block moves behind the player's last vehicle, unlike retail |
| 10 | form 8 with both clamps on the raw count | 896 | the first clamp is laid out the other way round |

Confirmed cause of the extra compare in the old form: `return` inside the loop is predicted as a loop exit (2%), and block reordering then copied
the test of the wanted level behind the second achievement test. The simulator needs at least 39% for that edge. In a helper the edge leads to
the end of the helper and gets the ordinary 39%.

What is left in form 8:

- After the object is found retail keeps `&info.rotation` in r7, the returned position in sl, and the offset 624 of the scene node in sl. Ours
  has the position and the offset in r7 and the rotation in sl. The frequency of these blocks is 12 of 10000, so the allocator rounds all
  reference frequencies to 1, and the costs are 40 for the offset, 32 for the rotation and 24 for the position. The rotation must come first.
  At a frequency of 26 (form 9) the offset falls behind it, but the position moves ahead.
- Retail spills the surface and keeps the physics object in fp and the triangle in r9. Ours spills the triangle.
- In the first clamp retail sets the loop length to 64 before the memcpy length; ours sets them the other way round and reuses the register.

## Round 30 (r30-w5, 2 attempts, 12 in total)

The saved source (form 8) needs three declaration changes in today's unit: `SpawnPoint::type` is `kind`, the lane count of `SpawnPointInfo` is an
`unsigned char` at +1, and `_getCopMetatype`, `spawn`, `setSpeed`, `isCop(int)` and `spawnNPCInVehicle` are declared. It then gives 906 of 908 bytes, with 60 differing
instruction lines. It stays the saved form.

| Attempt | Form | Size | Result |
|---|---|---|---|
| 11 | form 8 with the police test as four separate `if` statements, each with its own `continue` | 908 | rotation in r7, position and offset 624 in sl, as in retail. Block order of the police and achievement tests is wrong |
| 12 | form 11 with `vector3df place(noInit)` before `getSpawnObject` | 908 | same bytes as form 11 |

### Register choice: solved

The allocator uses frequency / 10 rounded down, with 1 as the minimum. In the priorities of form 8 rotation comes before both others only if the
part after `if (object)` counts 3 and the vehicle part 1. So the frequency of the first must be 30 to 39 (form 8: 12, form 9: 26, form 11: 32).
In form 11 only the surface and the triangle are left in the part after `if (object)`: retail spills the surface and keeps the triangle in r9, ours the other way round.

### Block order: open

The block order simulator gives form 8's order (retail's) with a probability of 15% to 39% for `level == 0`, and not with 50%. Form 11 has 50%, because both sides of
that test begin with a call (`isCop` and `getSpawnObject`), and the two call heuristics cancel out.
A condition with a call in `&&` or `||` always goes through a temporary bool. That gives 29%, but then the test of the bool
sends only 29% (form 8) or 65% (form 9) of the flow to `getSpawnObject`, and the frequency is too low.

Both conditions hold if the four separate tests stay and `getSpawnObject` is not in the block where they meet. `level == 0` then has 29%, and the
frequency would be 35. An inline constructor in between (attempt 12) does not separate the blocks.

Next step: find what stands between the police test and `getSpawnObject`. Then reverse the order in which the surface and the triangle are read.

## Round 31 (r31-w5): no form compiled, 12 in total

The flow was calculated for the open block order. With plain nested tests about 89% reaches `getSpawnObject`, which gives the needed frequency of 35.
`level == 0` needs 29% at the same time, so the block where the tests meet must not begin with the `getSpawnObject` call in the profile pass.

- The constructor label of attempt 12 did not help, because the block before the label is empty and GCC forwards it. A separator needs a
  statement that is still there in the profile pass. Retail shows no load or store between the meeting point and the call.
- A bool helper puts the 29% on the test of its result, and the frequency falls to 12 to 26.
- Two separate `police &&` tests let only about 56% through.

No form satisfies both conditions, so none was compiled. West Coast Hustle has no counterpart of this overload.

## Round 32 (r32-w4): six attempts, 18 in total, best form 17

Form 8 was rebuilt unchanged in today's unit first (906 of 908, 524 non-relocation bytes differ; not an attempt). The byte counts below are
mostly shifted branches, so the text describes what differs once branch offsets are ignored.

| Attempt | Form | Size | Differing bytes (no relocations) | Result |
|---|---|---|---|---|
| 13 | `object = 0` before the loop, loop condition `!object && i < candidates`, spawning after the loop | 996 | 673 | the loop condition is merged into one value; the register choices after the loop are retail's |
| 14 | form 8 with `if (object) break;` and the spawning in `if (object)` after the loop | 906 | 469 | the loop agrees; `place` and the rotation change places |
| 15 | form 8 with `if (!object) continue;`, police test as a bool with `< 50` | 942 | 749 | the body gets a frequency of 363 and moves into the loop |
| 16 | form 14 with the police test of form 15 and without the branch hint on `kind == 3` | 906 | 454 | `place` in r4, rotation in r7, last police branch as in retail |
| 17 (kept) | form 16 with the loop length from the first clamp, the memcpy length from the second, and the police test as `const int allowed; if (allowed > 0)` | 910 | 365 | both clamps and the spilled surface agree |
| 18 | form 16 with the new clamps and `if (i < candidates)` after the loop, `object` not initialised | 920 | 381 | the test after the loop is not removed; the car block moves out of line |

### Confirmed

- The spawning part stands after the loop. This replaces the round 30 target of 30 to 39 for its frequency, and the hint on `kind == 3` is not needed.
- Constants of a PHI leave SSA in the reverse order of the PHIs. Retail sets the loop length first, so it comes from the first clamp.
- Surface or triangle: both cost 16 times the frequency (in thousandths), and their priorities are cost / 18 and cost / 17, rounded down.
  At 18 both give 16 and the wrong one is spilled. At 19 they differ and the surface is spilled, as in retail.

### Left in form 17

1. The `IsAchievementCompleted(24)` block stands behind the last-vehicle block, in retail before it. The simulator gives retail's order for an
   entry frequency up to 503 of 10000; form 17 has 507, form 16 has 498.
2. Reload registers in the spawning part are rotated. Retail's first reload there is r2, which follows the r1 of the police test. So the first
   block of that part stands in its natural place. In form 17 it is the copy that jump threading made, at the end of the block chain. GCC keeps
   the copy because it has the PHI of `object`.
3. In the block for a list of exactly 64 entries retail sets r9 before r4.

### Next step

Find a form with the spawning part after the loop in which the threaded block has no PHI (as with the second null check in `SpawnPoint::spawn()`),
an entry frequency of at most 503, and a body frequency that is not between 180 and 189.

## Round 33 (r33-w3): six attempts, 24 in total, best form 23 (now the saved source)

Form 17 was rebuilt unchanged first (910 of 908; 64 lines differ when branch targets and pool offsets are ignored). The call targets of the saved form
agree with retail (27 of 27, `callees.py`).

| Attempt | Form | Size | Bytes | Lines that really differ | Result |
|---|---|---|---|---|---|
| 19 | form 17 with `for (;;)`, `return` at the end of the list and no test of `object` after the loop | 912 | 396 | 117 | spawning part has a frequency of 21, wrong registers there |
| 20 | form 17 with `vector3df place(noInit)` at the start of `if (object)` and `place = info.position` later | 916 | 399 | 119 | the spawning part stands in its natural place; all reload registers and saved registers in it are retail's |
| 21 | spawning in the loop, police test as nested `if`, `const quaternion& rotation` and `place(noInit)` before `getSpawnObject`, `if (!object) continue`, `switch` for kind 3 | 966 | 735 | large | the test of the wanted level gets 29 percent as needed; the spawning part gets 1095 and is moved into the loop |
| 22 | form 21 with `if (object) {... return;}` and the branch hint on `kind == 3` | 910 | 597 | 72 | the loop optimiser moves the rotation address out of the loop |
| 23 (kept) | form 22 with an unsigned copy of the metatype in place of the rotation reference, and `isLocked` in an `if` inside `if (kind == 17)` | 912 | 380 | 27 | block order, frame, slots and nearly all registers are retail's |
| 24 | form 23 with one variable for the list length and `min_(count, 64u)` as the memcpy argument | 930 | 664 | large | the first clamp uses other registers; not useful |

### Confirmed

- The separator that rounds 30 and 31 looked for exists. A statement without code (a conversion) followed by an inlined empty constructor splits the block where
  the police tests meet, because the label of the constructor stays. The level test then has 29 percent and `getSpawnObject` 1599 of 10000. An address of a
  member does not work as the statement, because it is loop invariant and moves out of the loop.
- `isLocked` tested in its own `if` takes the loop-exit estimate only when the kind is 17. The entry frequency falls from 522 to 487; the block order needs at most 503.
- The simulator gives retail's order for a frequency of the spawning part from 4 to 70, if the edge to the moving-car block has at least a third. A plain test gives
  13.7 percent and a `switch` 29, so the branch hint from attempt 4 is needed again.

### Left in form 23

1. Compare of `i` with the list length (two places): the operands are swapped. GCC puts the lower SSA version first. Jump threading in `vrp1` gives the length
   a new version from the list of freed names: 142 here, against 170 for `i + 1`. In form 22 it was 441. One name more or less taken from the list changes this.
2. Surface and triangle: retail spills the surface and keeps the triangle in r9 and the physics object in fp. All three cost 48 at this frequency (3 per reference). The live
   ranges are 18 for the first two and 17 for the triangle, so all get priority 2, and the triangle loses the tie. Retail's choice follows if the triangle's range is 16.
3. Block for a list of exactly 64 entries: retail sets r9 before r4. `uncprop` puts the `count` name back into the PHI argument of the memcpy length. Retail's order
   follows if the loop length also keeps the name there, because copies of names are emitted before constants.
4. Two extra bytes each for two branches, probably a consequence of the literal pool position.

Next step: item 1 and item 2 can be calculated from the `vrp1` and `ira` dumps before a form is compiled.

## Round 34 (r34-w3): two attempts, 26 in total, best form 26 (now the saved source)

Form 23 was rebuilt unchanged first (912 of 908, 27 lines).

| Attempt | Form | Size | Bytes (no relocations) | Lines that really differ | Result |
|---|---|---|---|---|---|
| 25 | form 23, `isLocked` with one `bool locked` and one `return`; loop length read from `count` after the first clamp, `count = min_(count, 64u)` for memcpy | 918 | 662 | 45 | the two achievement branches are retail's; the raw count is merged with the loop length |
| 26 (kept) | form 25 with an unsigned `candidate` parameter in `isLocked` | 908 | 18 | 11 | everything except one register choice is retail's |

### Confirmed

- Items 1, 3 and 4 of the round 33 list are solved.
- Item 4 was not the literal pool. When neither successor follows, GCC makes the likelier edge the taken one. Retail takes `beq` to the exit, so a failed
  achievement test has at least 50 percent there. A `return true` in the helper gets 39 percent; an assignment has no heuristic and gets 50.
- Item 1: `vrp1` gives the loop length a new SSA name from the list of freed names, last freed first. The freed names are those of the range assertions, in block order.
  The new name is the 13th one taken. In forms 23 and 25 this is an assertion about `candidate`, which has a low, recycled number. With the unsigned parameter
  the assertions of the lock test on `candidate` disappear, because the converted copy is dead afterwards, and the 13th name is one of `level` with a number above 400.
- Item 3: the loop length has to be a version of the same variable as the raw count. `uncprop` then puts the name back into both PHIs. The memcpy length is merged
  with the raw count only if its version is lower than that of the loop length, so the new name of item 1 solves this too.

### Left in form 26

Only item 2. Physics object, surface and triangle are in r9, fp and the stack; retail has fp, the stack and r9. The three costs are 48 (3 per reference).
The allocator divides by the number of remaining conflicts plus one, which is 18, 18 and 17. These numbers follow from retail's code, because all
values that are live there are needed later, and `info` dies at the triangle load. All three results are 2, and the triangle has the lowest allocno number and is spilled.

- The number follows the reverse order of the uses in the argument registers, so names or declarations of locals cannot change it.
- One conflict less for all three would exchange fp and r9 (triangle and physics object would tie after the surface).
- 16 f / 17 and 16 f / 18 give different integers for f from 10 to 17 and for 19, but not for 1 to 9. So the block frequency should be 100 to 179.
- With the present probabilities the simulator accepts at most 70 to 79 for the block order. With a higher frequency these all have to hold at once: last-vehicle
  block about 30 percent (now 15), `kind == 17` and `candidate == 64` about 28 percent each (now 13.7), exit after a failed achievement test 61 percent or more,
  `kind == 3` at least 50 percent, spawning part 100 to 120, entry frequency about 480. The entry frequency rises with every added exit, so
  no source form is known that gives all of them.

Next step: look for a source form with a call heuristic on the null test of `getVehicle()` (30 percent), and recalculate the entry frequency with the simulator before
a form is compiled.

## Round 35 (r35-w2): six attempts, 32 in total, form 26 stays the saved source

Form 26 was rebuilt unchanged first (908 of 908, 18 bytes, 11 lines). Form 32 is kept as `SpawnZoneSpawn-form32.patch` against the saved source.

| Attempt | Form | Size | Bytes (no relocations) | Result |
|---|---|---|---|---|
| 27 | form 26 with `object` declared before the loop, `if (object) break;`, and all spawning after the loop in `if (object)` | 912 | 397 | all registers of the spawning part are retail's; two pairs of stack slots are exchanged; two blocks move behind the body |
| 28 | type count, `setType`, position and the moving-car block stay in the loop and set `spawned`; the rest follows after the loop in `if (spawned)` | 906 | 199 | block order and all stack slots are retail's; `info.rotation` and the address of the temporary exchange r7 and r10 |
| 29 | form 28 with a `switch` in the lock test, `locked` assigned from the call, and a `FunctionScope` object | 922 | 383 | the test after the loop still gets 39 percent; the lock test is longer |
| 30 | form 29 without the scope object, `if (!...) locked = true;`, and `while (spawned) {... break;}` | 910 | 359 | 29 percent (call heuristic only), spawning part 75 |
| 31 | form 30 with the lock test in `isLocked(int)` and a named reference to the rotation in front of the constructor label | 916 | 663 | 50 percent, but the reference's block is merged with the head of the spawning part, which then has frequency 35 |
| 32 | form 30 with `break` in place of `return` after `_initRoadBlock` | 910 | 356 | 29 percent of 481, spawning part 139; physics object, surface and triangle are in retail's places (fp, stack, r9) |

### Confirmed

- The divisors in "Left in form 26" are 19, 19 and 18, not 18, 18 and 17.
- The push order of the register allocator can be calculated. An allocno can be removed when its remaining conflicts plus twice its conflicting hard registers
  plus one are at most 13. Otherwise the one with the lowest `cost / (remaining + 1)` is pushed, then the lowest cost, then the lowest number.
  This reproduces the order in the dumps of forms 26, 27, 28 and 30. For form 32 it gave the right order for physics object, surface and triangle beforehand.
- The stack slots need the summed frequency of `info` below that of the stack guard (three times the entry frequency). The entry frequency is 487 with
  form 26's lock test and 522 with the `switch`.
- The two heuristics on the test after the loop are early return (61 percent) and call (29 percent). `if` has both (39 percent), `while` only the second.

### Left in form 32

- r7 and r10 are exchanged between `info.rotation` and the address of the temporary, and the code that follows from it. The rotation is pushed too early because
  the scene-node offset costs 256 (vehicle block 70). With a vehicle block of 60 to 69, which means a spawning part of 130 to 138 instead of 139,
  the calculated order is retail's.
- `cmp r7, #0` and `beq` after the lock test are extra. `isLocked` as in form 26, with an unsigned parameter, does not have them.

Next step: form 32 with the `switch` inside `isLocked(unsigned int)`, and one change that lowers the frequency at the join after the loop from 481 to at most 477.
The `while` that runs once is inferred from the probabilities only.
