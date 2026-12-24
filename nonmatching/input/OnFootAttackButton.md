# OnFootControlHandler::handleAttackButton (nonmatching)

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
