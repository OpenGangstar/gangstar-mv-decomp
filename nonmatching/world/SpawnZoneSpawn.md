# SpawnZone::spawn(const SpawnPointInfo&) research

Inactive source for `_ZN9SpawnZone5spawnERK14SpawnPointInfo` (0x32d9c0, 904 bytes). No credit.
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
