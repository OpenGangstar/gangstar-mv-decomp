# WeaponManager::getKeepWeaponsWhenBustedCost (0x2c7a2c, 248 bytes): matched

## Update 2026-12-25: matched (r32-w3, first attempt of this visit, at least 12 in total)

The function is now in `src/game/combat/WeaponManager.cpp` and selected in `tu-weapon-manager`. All 248 bytes agree.

The form is the combined one of round 30 with one change. The test `type == 251 && !locked` stands in an inline helper `isOwnedWeapon` that returns the
`int` 0, 0 or 1, and the caller compares the result with 1.

Why it works: the notes of rounds 24 to 31 had worked out that the test in front of the body must be a separate test of a joined value and must be taken in 15% to
42% of the cases. GCC predicts a comparison of an integer with a constant other than 0 at 28%. A test against 0 gets no such prediction (50%, the result of round 30), and a
`bool` compared with `true` is folded to a test against 0. An `int` that is compared with 1 keeps the comparison until the branches are estimated. Jump threading
then removes it, and only the frequencies stay.

Inferred source: `isOwnedWeapon`, its `int` result, the comparison with 1 and `getShopWeaponCount`. Only their effect on the code is known. The member name `armor` is provisional.

The sections below are the earlier research. The source and patches they mention were removed after the match.

## Earlier research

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

## Round 30 (r30-w7): two more attempts, no match (at least 10 in total)

1. The weapon test in a helper, `if (type == 251) return true; return false;`, called as `if (isWeaponItem(type))`, the rest as in the patch.
   248 bytes. **All registers and stack slots are as in retail.** The helper's result is tested a second time, so the weapon
   block keeps 28% to 29% after jump threading. Block order is wrong: block reordering rotates the loop at the exit edge with the highest
   frequency. That is now the weapon branch (2548) instead of the `index == 1` test (2256 = 29.3% of 7780). In retail it is the
   `index == 1` test.
2. `if (type == 251 && !infos.weapons[index]->isLocked()) { count = helper(infos, index); ... } else if (...)`, with the count in a static helper.
   248 bytes. Block order as in retail, `index`, `type`, `total` and the item count in retail's registers. Only `infos` is wrong: it
   takes fp, and 1408 goes to the stack. The combined test goes through a temporary with 50%, so the body has frequency 4550 while the
   branch in front has 1248.

Together these bound retail's numbers. The branch to the first `isLocked` call must be below 24.8% (1248 = 13.7% fits), and the body behind
the combined test must have between 14.5% and about 42% of the loop frequency (`total` needs at least 1311, `infos` must stay below the
constant 1408). Form 2 with a prediction of 28% or 29% on the temporary instead of 50% meets all conditions. 29% would come
from a call directly at the start of the body, for example the count helper if it were inlined late. A static helper with one caller
is always inlined early, so a second caller in the same file would be needed; none is known.

Next: start from form 2 and look for a natural reason for 28% or 29% on the combined test.
Form 2 is saved as `WeaponManagerKeepWeaponsCost-combined.patch` (against 55164ed0).

## Round 31 (r31-w4): one more attempt, no match (at least 11 in total)

Form 1 of round 30 (`isWeaponItem(type)`), with the armour test in a second helper, `if (index != 1) return false; return type == 133;`: 248 bytes,
115 different. **All registers and stack slots are as in retail.** The two armour compares are now separate branches (28% for `index == 1`),
so the type test goes out of line. Retail needs the joined test `type == 133 && index == 1` (one condition with 50%, which expand splits into
two jumps of 70.7% each).

The conditions in numbers, for a later visit (loop frequency 9100, W = body of the weapon branch, A = armour body):

- `total` before the item count: W + A at least 4155. With the joined armour test A is 0.365 * (9100 - W), so W is at least 1312.
- `infos` below the constant 1408: W below about 3800.
- Rotation at the `index == 1` test: the edge from `type == 251` must stay below 0.293 times the frequency of that test, so it can only
  have 13.7% (value and call prediction together). 28% or 29% is always too much.
- W is therefore larger than its own predecessor, which only a joined condition gives (`type == 251 && !locked` through a temporary). Its test needs 15%
  to 42%. Of GCC's predictors only the call prediction (29%) and the null pointer prediction (15%) fit. The first statement of the
  body has to be a call when the branches are estimated, and it has to be inlined afterwards.

`unlockWeapon` handles the same weapon pairs (3 with 5, 7 with 8) with `getWeaponInList` and a `switch`. Not tried here: it does not change W.
