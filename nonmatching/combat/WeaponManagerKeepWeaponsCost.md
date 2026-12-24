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

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: at least 7)

The saved patch was rebuilt unchanged: 248 bytes, 17 differ, as noted above.

Both exchanged pairs are decided by cost in the ira dump: `total` 8024 against the item count 8720, and `index` 15968 against `type` 16520.
Retail needs `total` above the item count and `index` above `type`. The round 21 prediction for `total` (about 800 against 792) compared
priorities taken at different moments; at the same moment both have the same number of conflicts and only the cost counts.

All costs are block frequencies. The weapon branch (`type == 251`) has 13.7%, because two predictions are combined: "values are rarely
equal" (28%) and "the branch contains a call" (29%). By calculation:

- 28% gives `total` 8680: `index` wins, `total` just misses.
- 29% gives `total` about 8730: both pairs are as in retail, and 1408 stays in fp, `player` in sp+0 and `infos` in sp+4.
- 50% would give `infos` the register of 1408 again.

So retail's condition should carry only the call prediction. GCC leaves out the other one when the test compares with 0. A
`bool isWeapon = type == 251` that is used once does not help, because `031t.forwprop1` puts the compare back before the prediction
(`040t.profile`). No natural source form with that effect was found. No proposal.

## Round 29 (r29-w1): one more attempt, no match (at least 8 in total)

The weapon test as a `switch (type)` with the single case 251 (`if (!locked) { ...; continue; } break;`), the rest as in the patch: 248 bytes,
115 different. A switch with two edges gets no opcode prediction, so the profile dump shows only the call prediction, 29% for the weapon
branch. **All registers and stack slots are then as in retail**, which confirms the calculation of round 24. The block order is wrong, because the
expansion of a switch drops the probability (50/50 in RTL). The patch stays the closest form in bytes (17 different).

So retail has an ordinary condition that is not predicted as a comparison. A `bool` with two uses gives that (proved in `Trail::Update`), but the
second use has to vanish without another branch. `else if (!isWeapon && ...)` is not possible: retail sends a locked weapon
through the tests `index == 1` and `type == 133`, and jump threading would remove them. WCH's matched source tests the category directly.

Next: a natural second use of the weapon flag inside the weapon branch, where its value is known.
