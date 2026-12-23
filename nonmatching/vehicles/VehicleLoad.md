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
form 5. See "Block order" in `VehicleUpdateNPCEngine.md`.
