# HudScreen::getClickedTarget (Miami 0x2bd8fc, 728 B)

## Update 2026-12-25: matched (attempt 12, r29-w6)

`src/game/hud/Screen.cpp`, unit `tu-screen`. Forms 7 to 12 were tried in this visit. Each difference had one cause, and the dumps named it:

- **Block frequencies.** The `primary` slot and the place of the `isInAVehicle()` block need the box code at 4,970 to 5,110 of
  10,000 and a slightly colder entry. The `primary` test, the visibility tests and the vehicle test as separate
  `continue` tests, together with `return 0`, give 5,068 and 678. Each `continue` test with a call after it passes 78.6%
  (call and null-return heuristics). Form 7 (one chain, `break`) gives 1,934, because the null-return heuristic is gone.
- **Operand order of the sums.** The order follows the SSA versions of the six box floats. Scalar replacement takes those versions from
  the list of released names, last released first. The third one (X of the maximum) has to be high. That needs a copy chain that
  `forwprop` releases as a whole: an inline accessor that returns `flags & 1` as `bool`, used directly in a condition.
- **Store order of the padded box.** A compiler temporary keeps a stack address that alias analysis cannot compare with a spill slot, so its
  stores conflict with the reload of `ray`. A named variable does not have this problem. `const aabbox3d<float> padded(...)` gives the retail order.
- **Direction of the last branch.** At expansion the block after the branch must be the `continue` arm. An empty
  arm disappears earlier. `object = object->next; continue;` in a `while` loop, as in WCH, keeps the arm until crossjumping merges the copies.

| Form | Change | Size | Different bytes |
|---|---|---:|---:|
| 7 | One chain with the vehicle test, `break`, `return object` | 728 | 568 |
| 8 | `for` loop with separate `continue` tests, `return 0` | 732 | - |
| 9 | Form 8, flag accessor, vehicle test as a positive `if` | 728 | 8 |
| 10 | Form 8, accessor, named padded box, split visibility tests, nested vehicle test | 728 | 90 |
| 11 | Form 8, accessor, named padded box, vehicle test in an inline helper | 728 | 3 |
| 12 | Form 8, accessor, named padded box, `while` loop with explicit advances | 728 | 0 |

The accessor name `hasStateFlag0` is ours. The history below is unchanged.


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
