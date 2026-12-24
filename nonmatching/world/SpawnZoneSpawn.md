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
