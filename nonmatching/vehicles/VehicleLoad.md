# Vehicle::Load(Structs::Vehicle const&) near miss

- Symbol: `_ZN7Vehicle4LoadERKN7Structs7VehicleE`, retail 0x34d7e0 (Thumb), 1484 bytes, unit `tu-vehicle`.
- Source: `VehicleLoad.cpp`, form 3: 1488 bytes, 120 changed lines. `CustomVector::push_back` and
  `insertOverflow` are in `Vehicle.cpp`.
  Attempts: 6 of 6, the limit. No credit is claimed.

All field copies, the switch on the engine type and the node setup are equal.

## Remaining differences

1. The loop that fills `customVector` (0x34da3e to 0x34daec): ours is rotated by the block layout; retail is not, and has the
   slow path of `push_back` out of line, with `i = 0` set before the guard.
2. 0x34db94: retail loads `sceneNode` before the offset of the morphing record.
3. The engine sound blocks are in the order F450, V12, RUF in retail; ours has RUF before V12, whatever the source order.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 1480 | 130 |
| 2 | local `root` for the scene node | 1488 | 178 |
| 3 | the same without the local | 1488 | 120 |
| 4 | full `_M_insert_overflow` signature with fill length and `atEnd` | 1488 | 186 |
| 5 | growth size as `oldSize > 1 ? oldSize : 1` | 1480 | 148 |
| 6 | growth as a free function on references; local for the morphing record | 1488 | 120, same differences as form 3 |

The frequency of the loop body decides difference 1: 9100 with a guard probability of 85% in form 6, 93.3% in
form 5. See "Block order" in `docs/matches/Vehicle-updateNPCEngine-research.md`.

## Diagnosis, worker r21-d24 (no attempt used)

Form 3 was rebuilt unchanged in the current unit, whose vector helper has changed since: 1484 of 1484 bytes, 113 differing lines.

- Difference 1: `bb-reorder.c` rotates a loop only if its back edge has more than 4/5 of the frequency of the loop header. Here it
  has 91%, because only the loop-exit heuristic applies. Retail's loop is not rotated, so its back edge has at most 80%.
  Retail also sets `i = 0` before the guard. The original loop therefore needs another exit prediction, or another shape.
  No form with this effect was found.
- Differences 2 and 3 are unchanged. There is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleLoad.cpp` in today's `Vehicle.cpp`: 1484/1484, 209 differing bytes.

## Diagnosis, round 29 (r29-w6, 2026-12-25): no attempt used, parked

The saved form was rebuilt unchanged with dumps: 1484/1484, 215 differing bytes. The cause of difference 1 is not the back edge, as the
previous diagnosis says, but the slow path of `push_back`:

- `rotate_loop` in `bb-reorder.c` puts the block with the most frequent exit from the trace last. Here the edge to the slow path (15% of 9100 =
  1365) beats the loop exit (9% = 819), so the loop is rotated behind the test `finish != endOfStorage`. In retail the bottom test is last, so
  the edge to the slow path has to be below 819, a probability of less than 9%.
- The pointer heuristic alone gives 15%. Together with the call heuristic it gives 6.7% (610), which also puts the slow path and
  its `oldSize != 0` arm where retail has them. The call heuristic applies only if the first block of the slow path contains a call when the profile
  is made. So `insertOverflow` was still a call at that time in the original, and was inlined later, by the IPA inliner.
- Here `einline2` already inlines it, because it has one caller and its removal makes the unit smaller.
  A next visit needs evidence for a reason why the original kept the call, for example a second caller in the unit. Load is the only
  function of the retail unit with this growth code (the next one is in `DebugCamera::updateTouchInputs`).
- `i = 0` stands before the guard in retail and behind it here.
