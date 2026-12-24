# WeaponManager::getKeepWeaponsWhenBustedCost (0x2c7a2c, 248 bytes)

Status: nonmatching (register allocation). Source is in
WeaponManagerKeepWeaponsCost.cpp.

Best result: right size, every relocation matches, 24 non-relocation bytes
different. All instructions and branches match except register and stack-slot
assignment:

- retail spills `infos` to `[sp,#4]`, keeps `Player::s_player` at `[sp]`, and
  keeps the 1408 field-offset constant in fp
- ours keeps `infos` in fp, `player` at `[sp,#4]`, and 1408 at `[sp]`

What was needed to get this close:

- the item count read once into a local
- the cost products as separate statements, so GCC does not fold
  `*10/20000` into `/2000`
- the 133 type test written before the index test (GCC swaps them)

These three gave identical bytes: declaration order of the locals, an if
chain for the count, and a ternary for the count.

## Attempt count: at least 6 (limit 6)

The note names the kept form and three variants with identical bytes. The stages it lists before
the kept form imply at least two more. The evidence gives no exact number, so this is the number
it supports.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

The saved source pairs index 3 with weapon 8 and index 7 with weapon 5. Retail has index 3 with weapon 5 (+20) and
index 7 with weapon 8 (+32). An opcode comparison does not show this. The register difference is a priority question:
`infos` (414) beats the constant 1408 (268) because of stale block frequencies after jump threading. Nested `if`s
should avoid them. Proposal 0x2c7a2c, confidence medium.

## Extra attempt: `WeaponManagerKeepWeaponsCost.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: at least 7. It was compiled in tu-weapon-manager.

Nested `if`s for the first test, and the weapon numbers corrected: index 3 goes with weapon 5 and index 7 with
weapon 8. The saved source has them the other way round. Result: 248 of 248 bytes, 17 differ outside relocations
(24 before). 1408, `infos` and `player` are now where retail has them. Two register pairs are exchanged:

- `total` is in sl and the item count in r8; retail has r8 and sl.
- `index` is in r7 and `type` in r6; retail has r6 and r7.

The other selected functions of the unit stay the same.
