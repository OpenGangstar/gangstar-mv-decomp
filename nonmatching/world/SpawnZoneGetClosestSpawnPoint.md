# SpawnZone::GetClosestSpawnPoint

Miami `_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb`,
a 600-byte Thumb function at 0x32ea0c (GOT-free). It is a static function;
the first bool parameter is unused.

Flags: the default Thumb set.

Externals:
- `GetAllSpawnZones` (0x32e9bd)
- `SpawnPoint::hasCloseNeighbors` (0x32ccb5)
- `SpawnZone::peekSpawnedMetatype` (0x32c475)
- `GameObjectManager::isBoat` (0x29d7f1) and `GameObjectManager::isHelicopter` (0x29d82d)
- `CustomFree` (0x2813b9)
- the PLT helpers fsub/fmul/fadd/fcmplt/fcmpgt/f2iz/i2f

The archived form has the same size as retail (600 bytes) and the same
instruction sequence, control flow and calls. 30 non-relocation bytes
differ, first at 0x36. Stack slots are swapped between spilled values:

| Value | Retail | GCC |
|---|---|---|
| best | sp+12 | sp+16 |
| bestDistance | sp+16 | sp+24 |
| pointCount | sp+20 | sp+12 |
| i*4 | sp+24 | sp+20 |
| position.X | sp+36 | sp+40 |
| position.Y | sp+40 | sp+36 |

There is also one register-order swap in `cmp r1,r3` (type vs zone->type).

Points that made progress:
- vector3d needs a user copy constructor. This keeps the
  `object->GetPosition()` result in memory, so the X/Y/Z reloads and the
  Z = 0 store remain.
- Reading `zone->points[j]` at every use reproduces the info-address
  recomputation.
- The boat and helicopter tests are written with `!want` first.
- The object distance `(int)(point - object).getLengthSQ()` must be
  computed before the `best` test. GCC sinks it, which gives retail's
  Z,Y,X subtraction order.
- `int j` against an unsigned count reproduces the separate index copy
  and gives the 600-byte size.

Tried with no effect on slots:
- Declaring best/bestDistance before the zone vector.
- Flipping the `type` comparison.

Reading position.Y before position.X fixes the position.X slot (sp+36) but
reverses the load order.

Next hypothesis: hold the position in a different form, such as a member
of a temporary struct or reads through a pointer, so the X pseudo is created
after Y but loaded first. Changing how often best/bestDistance are used,
for example with a `found` flag, may reorder the spill-slot priorities.

## Attempt count: up to 9 (limit 6)

The note lists five steps that made progress, two without effect and the Y-before-X order. With
the first form that is up to nine, the highest number the evidence supports.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Measured slots of the saved form are as in the table, plus the compare order at +0x88 and register choices at
+0x1ba to +0x1c2 and +0x22e to +0x236. The declaration UIDs of the PHI variables (best 2030, bestDistance 2031,
i 2033, j 2036) do not cross a multiple of 31 or 61, so the UID wrap found in GetMetatypeFromName does not explain
the slots. The cause was not found. There is no proposal.

## Diagnosis r21-d23 (saved form recompiled unchanged with the flags of tu-spawn-point; no new form compiled)

600 of 600 bytes, 30 instructions differ. The spill slots follow the allocator's reference frequency, highest first:

| Value | Frequency (ours) | Our slot | Retail slot |
|---|---|---|---|
| type | 1262 | sp+8 | sp+8 |
| pointCount | 1090 | sp+12 | sp+20 |
| best | 1050 | sp+16 | sp+12 |
| i*4 | 1022 | sp+20 | sp+24 |
| bestDistance | 937 | sp+24 | sp+16 |
| position.Y, position.X | 749 each | sp+36, sp+40 | sp+40, sp+36 |

If the other values keep their frequencies, retail needs `best` and `bestDistance` each about 154 to 211 higher. `best` must stay
below `type`, and `bestDistance` must pass `pointCount`. So the block that updates both is hotter in
retail. It has 240 of 1000 in this form and would need 394 to 451. The block before it (the `hasCloseNeighbors` call) has only 384, so
the test `distance < bestDistance`, now predicted at 50%, must be more likely as well. Scaling the whole second half of the loop
does not fit, because it would lift two other values above `i*4`.

The two position values tie, and the tie is decided by the pseudo number. No source form was found. There is no proposal.

Free recheck 2026-12-25 (not counted): `SpawnZoneGetClosestSpawnPoint.cpp` in today's `SpawnPoint.cpp`: 604/600, 337 differing bytes.

## Round 29 diagnosis (r29-w7), no new form compiled

The saved form was rebuilt inside today's `SpawnPoint.cpp` with the unit's declarations (`zone->SpawnPoint::type` at +40, the 44-byte records
at +112, whose `spawnPoint` is at +36). It gives 596/600; the 4 bytes are the destructor of the local vector, which is a call there and inline in retail. The slots differ
as in the table above.

The slot order gives inequalities for the block frequencies (block 1000 = hottest). F is the block that reads the point's position, U the
block that updates `best`, N the block that calls `hasCloseNeighbors`, O the block with the object distance, p1 and p2 the chance to pass the boat and the helicopter test:

- `best` below `type`: F + U < 1171. `bestDistance` above `pointCount`: 0.933 F + U > 1064.
- `pointCount` above `i*4`: p1 < 0.76. `i*4` above the object's X: F + O <= 897 + 255 p1.
- The Z difference between the position and `object`: N + 95 <= 3 O <= F + 32.
- F = 655 + 255 p1 p2.

The saved form has F 719, U 240, N 384, O 192 and p1 = p2 = 0.5. The chance of the `distance < bestDistance` test must therefore rise from 50 % to about 60 to 80 %,
and with 71 % both kind tests must rise to about 71 % too. No heuristic of GCC 4.4 gives that for a plain `continue`. A bool helper
around the distance test makes it worse (29 %, the call heuristic). `if (!want && is) continue; if (want && !is) continue;` breaks the
fourth inequality by calculation. No form is justified. Attempts: 9, none in round 29.

## Round 31 (r31-w5): read again, no form compiled, 9 in total

The frequencies that round 29 asks for (60 to 80 percent for the distance test) have no known source form.

## Round 32 (r32-w4): no form compiled, 9 in total

The inequalities of round 29 were solved for the probabilities behind the point's position. `best && !(distance < bestDistance)` has to let about 63 to 70
percent through (now 53), `hasCloseNeighbors` needs about 42 to 50 percent, and the two object-distance tests together have to let 50 to 70 percent through
(now 25). `continue` has a hit rate of 50 in GCC 4.4 and changes nothing. A redundant test only lowers frequencies, and a bool or int that collects
the result puts a call estimate on the test. No form gives these values.
