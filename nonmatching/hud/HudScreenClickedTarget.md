# HudScreen::getClickedTarget (nonmatching)

| Field | Value |
|---|---|
| Symbol | `_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb` |
| Address | 0x2bd8fc |
| Size | 728 B |
| Source | `HudScreenClickedTarget.cpp` |
| Basis | Adapted from WCH `CameraManager::getClickedTarget` |
| Best result | 728 B, like retail. Frame, registers and calls agree |
| Attempts | 6 of 6 |

No unit was created.

## Verified Miami deltas

- Primary type is `s_type[] == 8`.
- Characters for which `isInAVehicle()` is true are skipped.
- The scene node visibility test is `node+284 & 1`.
- `getSkinMesh` is vslot +152 and `isDead` is +136.
- `GameObjectManager::isVehicle(obj)` selects the transformed box (vslot +52) over the plain box (+48).
- The padding is doubled when the object is a character and `Player::s_player+1416 & 1` is set.
- The padded box is tested with `aabbox3d<float>::intersectsWithSegment(line, near, far)` at 0x2a4614.
- `minimum = MinEdge + n*padding` and `maximum = n*padding + MaxEdge`.
- `line3d` needs a copy constructor so it is passed by reference.

## Forms tried (6)

| Form | Size | Result |
|---|---:|---|
| 1. WCH scalar staging of the box, `while` loop with `continue` | 724 | Loop invariants in registers, box floats spilled |
| 2. Box assigned in an if/else, same loop | - | As form 1 |
| 3. Box from a conditional reference, same loop | - | As form 1 |
| 4. `for` loop, all conditions in one `&&` chain, `return object` and `return 0`, scalar staging in a helper | 732 | Frame and registers of retail |
| 5. Form 4 with the vehicle check as its own `continue`, and the box assigned as a whole | 732 | Loads of the box in another order |
| 6. Form 5 with the box code in the function and a member-wise `vector3d::operator=` (this file) | 728 | Loads as in retail |

## Why the loop form matters

GCC tests every `if (a || b) continue;` through a flag of its own, and each
test gets 29 to 50%. In form 1 the box code ends with a frequency of 280
against 9550 for the loop header, so the loop invariants get the registers.
With one chain it is about 7000 and the box floats get them.

## Remaining differences

- `primary` is at sp+40 here and at sp+32 in retail; the two temporaries at
  sp+32 and sp+36 are at sp+36 and sp+40 in retail.
- Operand order of some additions. Retail has min + max for X and Y of the
  centre, and product + max for X of the maximum. The order follows the SSA
  versions. Form 4 has the X of the minimum like retail, form 6 does not.
- The `isInAVehicle()` call is the first out-of-line block here and the last
  in retail, with the opposite branch. The block of the type test before it
  ends a trace, because its edge to `getSkinMesh()` has frequency 36 and the
  limit is 5% of the entry frequency (740, so 37). A slightly colder entry
  would continue the trace and give the order of retail.

Free recheck 2026-12-25 (not counted): `HudScreenClickedTarget.cpp` in today's `Screen.cpp`: 728/728, 138 differing bytes.
