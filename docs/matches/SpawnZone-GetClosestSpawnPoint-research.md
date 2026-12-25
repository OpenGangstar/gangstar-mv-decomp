# SpawnZone::GetClosestSpawnPoint

Update 2026-12-26: matched (round 37, r37-w5, attempts 11 to 15, 15 in total). `_ZN9SpawnZone20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEiPK11LevelObjectbbb`
(0x32ea0c, 600 bytes) stands in `src/game/world/SpawnPoint.cpp`; the whole unit `tu-spawn-point` is EXACT. The source has no statement that only steers the compiler.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 11 | kind tests in a helper that returns the record or null, one joined condition for the update | 600 | 33 |
| 12 | form 11 with an accessor for the kind, the count written as `finish - start`, the position copied into a vector, and a downcast that keeps the update block alive | 612 | 244 |
| 13 | form 12 with an inlined constructor in the update block | 600 | 12 |
| 14 | form 13 with the kind tests as `(want && !is) \|\| (!want && is)` | 596 | 424 |
| 15 | the two joined kind tests with a plain `continue`, the joined update condition, no helper, no downcast, no constructor | 600 | 0 |

## Causes

- `(wantBoat && !isBoat) || (!wantBoat && isBoat)` contains calls, so GCC evaluates it into a bool and tests that. Two things follow. The `want` test
  gets 29 percent, because its arm starts with a call. And when the bool is threaded, the copy that leads to the helicopter test goes to the end
  of the instruction chain, behind a block whose last reload is r1. Retail's reload registers r2, r0/r1, r2/r1 in the helicopter blocks show exactly that.
- `(!best || distance < bestDistance) && (!hasCloseNeighbors || (in range))` is joined as well. All rejecting edges meet in one block of 4792. The two threaded kind tests
  leave rejecting edges of only 158 and 79. The block that updates `best` holds only PHI copies, disappears, and is split off again when GCC
  leaves SSA form, with what is left of 9100: 4071. Retail needs 3910 to 4500. So `bestDistance` (1105) passes `pointCount` (1090), and `best` (1218) stays below `type` (1262).
- An inline accessor for the kind gives its value a later SSA name than `type`, which puts `type` first in the compare. The count written
  directly gets an earlier name than the loop index, which puts the count first.
- `vector3df searchPosition = position;` is split into scalars. They get pseudo numbers in the other order than two float locals, which settles the tie between sp+36 and sp+40.
- The accessor stands in front of the function (`kindOf`) and is not a member. A new member of `SpawnZone` moves the declaration numbers and changes the PHI order in
  `SpawnPoint::CreateAllSpawnInstances`.

The older notes below looked for one estimate that would give the update block its frequency. The block has no estimate of its own.

## History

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

## Round 33 (r33-w3): 1 new attempt, 10 in total

The saved form was rebuilt with dumps inside today's `SpawnPoint.cpp` (body placed before `GetVisibleSpawnZones`, `GameVectorBase<SpawnZone*>` as the
local vector). It gives 604/600 with 337 non-relocation bytes; the 4 extra bytes are the address `&zone->roadBlocks` that is kept in a register.
Reading a record through `roadBlocks.start[index]` instead of a reference to the list removes them.

New form 10: the whole loop body is a static helper `considerPoint(...)` that is called once and inlined late. It takes `best` and `bestDistance` by
reference, leaves with `return`, and tests the object distance through `isBetween(value, low, high)`. Result 600/600, but 430 bytes differ.

- Confirmed: in a helper that is inlined late, every reject with `return` gets the early-return estimate, so 61 percent pass. The first condition
  `best && !(distance < bestDistance)` then lets 63.6 percent through, and both kind tests 61 percent. All three are inside retail's range. A plain
  `continue` in the loop is 50 percent (saved form).
- Confirmed: `point` and `distance` must not be variables of the helper. GCC joins a variable of an inlined function with `best` and `bestDistance`
  (rename of SSA copies allows it only for inlined variables). That gives two sets of registers and copies, and causes nearly all of the 430 bytes.
- With those estimates, F = 750 and N = 477. The object-distance tests then have to let 53 to 76 percent through together. `isBetween` lets 25 percent
  through. By calculation: two direct `return`s give 30 (the block that updates `best` ends in the return and cancels the second estimate); a helper of the form
  `if (!(value < high)) return false; return value > low;` gives 50, because the second branch gets 100 percent when the first is threaded. That misses
  `bestDistance` above `pointCount` by about 7 of 1090.

Tools of ROUND33.md: redundant tests, two statements for `else if`, a joined int and helpers inlined early only change blocks that are already at 50 percent
and cannot reach 53. A `bool` helper for the second half moves `hasCloseNeighbors` to 61 percent (limit 50). Cases, constructors with a guard and
operand-order tools do not apply. Next step: a late helper for the kind tests that keeps `point` and `distance` in the caller, together with a source form in which
at least 53 percent pass the object distance.

Call targets of the saved form checked against retail on 2026-12-25: 31 of 31 agree.

## Round 34 (r34-w3): form 0 of round 33 rebuilt, no new form, 10 in total

The saved form inside today's `SpawnPoint.cpp` gives 604 of 600 bytes with 337 differing, as in round 33, and all 31 call targets agree. The cause is
still the frequency of the block that updates `best`, which sets the order of the spill slots.

Tools of ROUND34.md: a late helper is the only one that reaches the 61% needed for the kind tests, and round 33 shows why the whole loop body cannot be that helper.
For the object distance, two rejects with an early return let 37% through (30% where the second is cancelled) and a `bool` helper 50%; 53% are needed.
The null-check helper found in this round applies to pointers returned by a call, which these tests do not have. No form was justified.

## Round 35 (r35-w2): form 0 of round 33 rebuilt, no new form, 10 in total

604 of 600 bytes with 337 differing, and all 31 call targets agree.

The finding from `GS3DStuff::checkVehicleProximity` does not apply. It concerns stack slots that are given out while SSA form is left. Here the slots belong to values spilled by the
allocator and follow the summed frequency; only the two position values tie.

The inequalities of round 29 were solved once more with the estimates of the dump. `best != 0` has 93.3 percent (pointer 85 and call 71), `distance < bestDistance` 50, so N = 0.5335 F.
With r as the share of N that reaches the block updating `best`, U = 0.5335 F r. The first two inequalities then leave a small window for F, the block that reads the position:

| Object-distance test | r | F allowed | Other condition |
| --- | --- | --- | --- |
| two tests with `continue` (25 percent, saved) | 0.625 | 840 to 878 | p1 at least 0.70, and below 0.76 |
| `bool` helper (50 percent) | 0.75 | 798 to 836 | p1 at least about 0.55 |

F is 719 now. A `bool` helper for both kind tests gives 782 by calculation, which misses the second row by 16. A helper that returns the point or null gives 773 (85 percent) or 849 (93.3).
849 fits the first row, but then p1 must be 0.70 to 0.76, and the tests in such a helper get 50, 61 or, with a null return, a much higher value. So none of the known estimates
satisfies all conditions, and no form was compiled. Next step: a form in which the two kind tests together pass 56 to 71 percent, with the object distance in a `bool` helper.

## Round 36 (r36-w5): saved form adapted to today's unit, no new form, 10 in total

`SpawnZoneGetClosestSpawnPoint.patch` replaces the separate source file. It applies to today's `src/game/world/SpawnPoint.cpp` and gives 600 of 600 bytes with 33 differing
(before: 604 and 337). The function itself is unchanged. The records are read as `zone->roadBlocks.start[j]`, without a reference to the list, and the local vector is
`GameVectorBase<SpawnZone*>`, whose destructor is inline as in retail.

What differs is what the table at the top shows: the slots of six spilled values, the operand order of three comparisons (`type`, and twice `pointCount`), and a few reload registers.

Tools of ROUND36.md and the findings of this round:

- A statement that keeps the block of a PHI copy alive until GCC leaves SSA form (this matched `Character::getClosestVehicleFrom`) does not help. The block that updates `best` has
  2396 of 10000. What is left of the loop end after all other edges are subtracted is 2398, so the block has the same frequency either way. Retail needs 3940 to 4510 with today's F.
- With F at 7189, the block that calls `hasCloseNeighbors` has 3836. That is already below the 3940 that its successor needs. So F or the `distance < bestDistance` test has to rise first. The object-distance tests
  alone can never be enough.
- A joined bool for `!best || distance < bestDistance` is tested at 50 percent, which lowers that block to 3595.

No form was justified. Next step as in round 35.
