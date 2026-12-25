# Vehicle::collision

Update 2026-12-25: matched in `tu-vehicle`, 0x34cba0, 1222 bytes, round 33, 2 attempts in that visit (13 in total).

| Form | Change (each on top of the one before) | Size | Differing bytes |
|---|---|---:|---:|
| 12 | the condition of `pokeCarBar` negated and joined with `&&`, the `impactFlags` arms first, `pokeCarBar` in the `else` | 1222 | 23 |
| 13 | `const Vector3& front = GetFront();` instead of a named copy for the front used in `frontDot` | 1222 | 0 |

- **Registers.** The condition contains a call, so it goes through a flag that is tested again. When that test is threaded, the block that the first incoming edge
  leads to takes over the old test block with the frequency of that edge alone, and the other target gets a copy with the sum of its edges. With `a || b || c || d`
  the first edge leads to `pokeCarBar` (1657). With `!a && !b && !c && !d` it leads to the other arm, and `pokeCarBar` gets the sum, about 3300. It loads two
  globals, so the GOT base becomes dearer than the offset 384 and gets r5. The blocks with `impactFlags` keep their estimate of 1384, so the block order stays right,
  which form 9 did not achieve. The arm order also corrects the rotation of the reload registers behind it.
- **Schedule.** As a temporary, the front vector is read only after the spill stores of `impact`, as in retail. As a named local it is read before them.
- **Inferred source:** the second null check of `other` in front of the speed test (form 11). GCC removes it and it leaves no instruction.

## Earlier notes

- Symbol: `_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_`, retail 0x34cba0 (Thumb), 1222 bytes, unit
  `tu-vehicle`.
- Source: `VehicleCollision.cpp`, form 11: 1222 bytes, 65 different without relocations (form 8: 118 by the same count). Attempts: 11. No credit is claimed.

### Remaining differences

1. Operand order of the two player tests, 0x34cd56 and 0x34cd8a: retail has `cmp s_player, driver`.
2. r5 and r7 are exchanged: retail keeps the GOT base in r5.
3. Spill slots. Retail: impact.X sp+32, Y sp+36, Z sp+44; front.X sp+16, Y sp+24, Z sp+28; `slide` sp+20;
   `soft` sp+40.

### Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 1232 | 370 |
| 2 | `soft` as `type == 11 \|\| type == 8`, player operands turned round, `invulnerable` set in both arms | 1220 | 269 |
| 3 | inline `isPlayer(driver)`; speed test nested | 1224 | 203 |
| 4 | `Player::s_player == attacker` with a local | 1224 | 227: right operands, wrong load order |
| 5 | `other->driver == Player::GetPlayer()` | 1224 | 203 |
| 6 | `Player::GetPlayer() == other->driver` | 1220 | 255 |

### Diagnosis, worker r21-d24 (no attempt used)

Form 5 was rebuilt unchanged in the current unit: 1222 of 1222 bytes, with the same instructions apart from registers, slots,
some scheduling and the operands of the two player tests.

- The player tests in retail load `other->driver` first and compare the converted `s_player` with it. The exact functions
  `Boat::playDriveSfx` and `Vehicle::startDriving` get operands in this order from a local that holds the driver, declared
  immediately before the test. Form 4 used a local too and got a wrong load order; its exact text is not saved. An inline
  helper with a parameter, `return s_player == character;`, evaluated separately for each test, should give both orders.
- r5 and r7: the register for the offset 384 of `flags` is coloured just before the GOT base and takes r5. In retail the
  GOT base comes first. The change to the player test does not explain this, nor the spill slots.

This is a low-confidence idea, so there is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleCollision.cpp` in today's `Vehicle.cpp`: 1222/1222, 151 differing bytes.

### Round 29 (r29-w6, 2026-12-25): 2 attempts, total 8, parked

| Form | Change | Size | Different bytes |
|---|---|---:|---:|
| 5 | saved form, rebuilt unchanged | 1222 | 157 |
| 7 | inline `isPlayer(character)`, and `getVelocity()` that returns the velocity by value | 1222 | 130 |
| 8 | `other->getDriver() == Player::GetPlayer()` instead of `isPlayer`, `getVelocity()` kept (saved now) | 1222 | 128 |

Solved, confirmed by the bytes and dumps:

- **Spill slots.** `getVelocity()` returns by value. Scalar replacement then names the six components from the list of released SSA
  names, last one first, so their pseudos have descending numbers and share the slots of retail.
- **Operands of the player tests.** With the getter, the condition is folded again when the copies are removed, and the operand with the
  lower SSA version (the PHI of the converted `s_player`) goes first, while the driver is still loaded first. The
  `isPlayer` helper gives the opposite order, because the PHI inside an inlined body gets a high version.

What is left has two causes, both block frequencies:

1. r5 and r7 (all remaining register differences). IRA spills first the cheapest of four allocnos: `this`, the impact pointer, the
   GOT base and the offset 384. The GOT base costs 49,560 and the offset 51,528. Retail needs the GOT base above the
   offset, so the blocks that load `s_player` and the managers have to be about 20% more frequent together (or the offset cheaper).
2. The speed test block of the attacker (frequency 255) comes before the block of `addFrontWeight(amount * 0.5f)`
   (227), and after it in retail. The first must be below the second.

Ideas for a next visit, not compiled: the vehicle of the player in a local before the test of `pokeCarBar` removes the flag of that
condition and raises the block (about +130 of the +246 reference units that are needed). Alone it does not turn the order. An `attachedBody` test
that is not predicted as a pointer test gives the speed test 150, but makes the GOT base cheaper.

### Round 30 (r30-w7, 2026-12-25): 2 attempts, total 10, parked

| Form | Change (from form 8) | Size | Result |
|---|---|---:|---|
| 9 | vehicle of the player in a local before the test of `pokeCarBar` | 1218 | GOT base in r5 and offset in r7 as in retail, but the `pokeCarBar` block (3244) is placed in line, and `cmp r4, r0` is turned round |
| 10 | everything after `force > 10` nested instead of the early return | 1222 | frame 0x4c instead of 0x5c, because the two `front` vectors share a slot; same block frequencies |

Form 8 stays the saved form. Form 10 shows that the early return is right. Read from the dumps:

- Without the local, the condition of `pokeCarBar` contains a call and is evaluated into a flag that is tested again. When the retest is
  threaded, the copy of the block takes the frequency of the first incoming edge only: 1657 (`flags & 0x1000`) for `pokeCarBar`, 255
  (`driver == player`) for the speed test. The sum of all edges is not used.
- Without the flag, the block gets the sum (3244), which is enough for the register order. The two `impactFlags` blocks
  then drop to 327 each. That is below the 5% limit of block reordering, so the trace stops and `pokeCarBar` moves in line. Retail
  therefore needs both: `impactFlags |= 1` at 500 or more, and about 2,460 more frequency units on GOT references.
- For the speed test, the edge `driver == player` must be below 227. A `damage <= 15` test without the call prediction (50% instead of
  29%) would give 180 and leaves the GOT cost nearly unchanged; no source form for that is known.

### Round 32 (r32-w4): 1 attempt, 11 in total, parked

Form 8 was rebuilt unchanged with dumps first (not an attempt): 1222 bytes, 118 different without relocations.

| Form | Change (from form 8) | Size | Different bytes, no relocations |
|---|---|---:|---:|
| 11 (saved) | `!occupant->attachedBody \|\| (other && other->getDriver() == Player::GetPlayer())` | 1222 | 65 |

Cause 2 of round 29 is solved. GCC estimates the block frequencies before it removes the second null check of `other`, so the edge
`driver == player` falls from 255 to 217 of 10000. That is below the 227 of `addFrontWeight(amount * 0.5f)`, and the block order agrees with retail.
The same effect matched `SpawnPoint::spawn()`. The second check is inferred from this effect only.

Cause 1 is open: r5 and r7 are exchanged, with a few scheduling differences near 0x34cc56. The GOT base now costs 49,328 and the offset 384 costs 51,528.
Retail needs either about 2,750 more frequency units on blocks with a GOT reference, or the `type == -1` branch at about half its frequency. The
second would follow from 13.7% instead of 28%, the value of an equality test whose branch begins with a call. Retail shows no call there, and no
form that gives it is known.
