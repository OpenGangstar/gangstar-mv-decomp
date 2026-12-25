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
