# OnFootControlHandler::handleAttackButton (0x2c2d1c)

Update 2026-12-25 (round 29, r29-w8): matched. `OnFootControlHandler::handleAttackButton` (0x2c2d1c, 728 bytes) is in
`src/game/input/OnFootControlHandler.cpp`, unit `tu-on-foot-control-handler`, which is exact with 26 functions. Four attempts
in this visit, 10 in all, without `__builtin_expect`.

Causes of the old differences:

1. The body is a `switch` on the button state: the press as `default` falls through to state 1, and states 2 and 3 come last.
2. The ammunition test has the form of the matched `DrivingControlHandler::handleAttackButton`:
   `!isMelee() && getClip() <= 0 && !hasAmmo(...)` with the dry sound first. The form `a || b > 0 || hasAmmo(...)` ends in a call that
   returns `bool`, so the front end keeps its value in a temporary. Prediction then sees a 50% test of a PHI, and after jump threading the
   block that sets `triggerPressed` keeps a frequency of 384 where it should have 1496. That low frequency started the trace in
   the last round of the block reordering, which pulled the `continuousFire = true` store into line.
3. States 2 and 3 have the release statements each. The first copy gets the early-return hint for its `isGrenade()` test (39%), the
   copy at the end of the function does not (29%). The compiler merges the copies and the test ends at 34%, which keeps the
   throw in line as in retail. One shared copy for both states also changes the compares into a range check.

Forms compiled in this visit:

| Form | Size | Result |
|---|---|---|
| `switch`, release cases first through an inline helper called twice | 724 | order wrong at two blocks |
| the same with the release statements written out twice | 724 | same bytes |
| driving-handler ammunition test, one release copy for states 2 and 3 at the end | 740 | range check, release out of line |
| the same with two release copies at the end | 728 | exact |

The rest of this file is the earlier research.

## OnFootControlHandler::handleAttackButton (nonmatching)

| Field | Value |
|---|---|
| Symbol | `_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton` |
| Address | 0x2c2d1c |
| Size | 728 B |
| Source | `OnFootAttackButton.cpp` |
| Best result | 138 differing lines (standalone probe, branch targets and calls masked) |

No unit was created.

## Verified in the source

- The instruction sequence is correct, including the inlined clock reads.
- The 2/3 release test only stays as two separate compares (`cmp #2 beq; cmp #3 beq`) when the type is read through an inline accessor, `EvVirtualButton::getType`. Reading the field directly folds the test into a range check.
- The clock read (`Application+0x179bc -> +32 -> vslot 4`) must be written out at each use. A static inline helper is emitted out of line and called instead.

## Remaining difference: basic-block placement

- Retail has one shared epilogue. The held path jumps to it after the inline release block. GCC duplicates the epilogue after the held path.
- GCC then places the "grenade with empty clip" check before the release block. Retail places it after the epilogue.
- Retail also emits the `weaponType == 10 -> continuousFire = true` store and the `elapsed > cookTime/2` test with the opposite sense.
- The probe used the stock flags. Retail does not use the stack protector here.

## Forms tried (6)

| Form | Differing lines |
|---|---|
| Plain if-chain | 225, plus a range-folded compare |
| `switch` with fallthrough | 116, but range compare |
| Accessor if-chain | 166 |
| Inlined clock reads (this file) | 138 |
| Release written as if/else without `return` | 138 |
| Whole body wrapped in the guard without early returns | 164 |

## Proposed annotations

| Location | Name |
|---|---|
| Character vslot 79 (+316) | `getCurrentWeapon` |
| Character vslot 80 (+320) | `getCurrentWeaponInfos` |
| Character +1093 | `continuousFire` (weapon type 10) |
| Character +1460 | `throwHoldTime` |
| Character +1638 | `sprinting` |
| Character +1776 | `attackHeld` |
| Weapon +112 | `cookTime` |
| Weapon +163 | `triggerPressed` |

Free recheck 2026-12-25 (not counted): OnFootAttackButton.cpp in today's tu-on-foot-control-handler: 724/728, 518 differing bytes.
