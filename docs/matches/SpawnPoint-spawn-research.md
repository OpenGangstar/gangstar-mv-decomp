# SpawnPoint::spawn()

## Update 2026-12-25 (r32-w4): matched

468 of 468 bytes in tu-spawn-point, with two attempts this visit and eight in total. The source is in `src/game/world/SpawnPoint.cpp`.

The missing piece was the frequency of the block after the null check, not an extra reference to the random value:

- The profile pass estimates the block frequencies before value-range propagation removes redundant tests. When a removed test
  stood in front of a block, the block keeps the lower frequency that the test gave it.
- A second null check of `object` behind the early return is such a test. It leaves no instruction. The body drops from 763 to
  685 of 1000, so the GOT offset of `s_metatypesSpawnCst` falls behind the random value in the allocator, and all registers agree.
- The second null check is inferred from this effect only. Its exact spelling in the original is not known.

Forms compiled this visit:

7. `if (candidate < 0) return;` before `getSpawnObject`: also removed later, body at 483 of 1000, 472 bytes, 229 differing. The
   random value and the GOT offset are right, but the body is now too cold and `object` loses r4.
8. **Matched:** `if (!object) return; if (object) { ... }`.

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

## Round 29 (r29-w7, 0 attempts, 6 in total)

The saved form was rebuilt in today's unit with dumps (460 of 468; the frame, the blocks and their order agree with retail). The missing 8 bytes
are the copies for r8. Allocator priorities, with cost = 8 times the sum of the block frequencies of all references:

| Value | References (frequency) | Cost |
|---|---|---|
| GOT offset of `s_metatypesSpawnCst` | definition and use in the first block (1000 each), use after the null check (763) | 22104 |
| random value | definition and use in the first block (1000 each), test of bit 0 (487) | 19896 |

The random value needs 2208 more, which is one more reference in a block with a frequency of at least 276. A search over the four branch
probabilities before the null check found no set that keeps retail's block order and gives the test of bit 0 a higher frequency than the block
after the null check. So the cause is an extra reference to the random value that leaves no instruction, and not a probability. No form that
gives such a reference is known, so nothing was compiled.

## Round 31 (r31-w5): no form compiled, 6 in total

The West Coast Hustle version (`SpawnPoint::spawn()` in its `SpawnPoint.cpp`) was compared for the missing reference to the random value. It uses `random` in the same
two places only, the remainder and the test of bit 0. Its `else` branch, which gives up for police models above the wanted level, is not in Miami's
listing. No form was justified.
