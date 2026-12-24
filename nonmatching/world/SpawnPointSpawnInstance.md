# SpawnPoint::spawn() (nonmatching)

- Symbol: `_ZN10SpawnPoint5spawnEv`, retail 0x32dfe0, 468 bytes, area world. No credit.
- Six attempts, the limit. The last three were compiled inside tu-spawn-point.
- Best result: 456 against 464 (last instruction offsets), 27 diff lines, all of them register
  choices and the copies they need. Frame size, stack slots, calls and branches agree.

## Attempts

1 to 3. Single-function unit, 468/468 bytes with 329 differing bytes: 84-byte frame, and the
   wanted-level test as `cmp level, cops`.
4. Inside the unit, with the `getLevel()` accessor: the test becomes `cmp cops, level` and the
   frame becomes 76 bytes (33 lines).
5. **Kept:** `object->physics` read into a local before the `Init` call, which puts the three
   spilled arguments in retail's slots (27 lines).
6. `if (object) { ... }` instead of the early return: the same bytes as 5.

## Open

Retail gives r7 to the random value and r8 to the GOT offset of `s_metatypesSpawnCst` and to
the scaled metatype. This source does the opposite. The IRA dump of attempt 5 gives the GOT
offset a priority of 2210 (cost 22104) and the random value 1989 (cost 19896), so retail's
random value has one more use, or its GOT offset is used in a colder block.

Free recheck 2026-12-25 (not counted): `SpawnPointSpawnInstance.cpp` in today's `SpawnPoint.cpp`: 460/468, 334 differing bytes.
