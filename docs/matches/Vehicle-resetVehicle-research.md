# Vehicle::resetVehicle research

## Update 2026-12-25: matched (attempt 7, r29-w6)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`, 116 bytes at 0x3468e0. The source assigns whole vectors: `basisX = Vector3(1, 0, 0)`,
`basisY = Vector3(0, 1, 0)`, `basisZ = Vector3(0, 0, 1)`, then the single fields, then `basis30 = Vector3(0, 1.5f, 0)`.

Why: the zero must exist before the last store of 1.0, so zero stores have to stand between the stores of 1.0 in the source. The
second scheduling pass then moves them down, because the stores of 1.0 have to come before r2 is reused for the field offsets and
so get a higher priority. Retail's store order is therefore not the source order, which misled the six earlier attempts.

The history below is unchanged.

Symbol `_ZN7Vehicle12resetVehicleEv`, Miami retail Thumb `0x3468e1`, 116 bytes,
GOT-free. It makes a virtual SetPosition call (+108) and a direct call to
`_ZN7Vehicle16resetPreviousPosEv` (0x3467a5, bind as external).

## Flags

Usual Thumb set with `-mtune=xscale -fno-strict-aliasing` (see attempt 4).

## Attempts (6, the limit)

| # | Change | Result |
|---|---|---|
| 1 | Stores in retail order (kept source) | 116 bytes, first diff +0x1b |
| 2 | Named `zero`/`one` locals | identical to 1 |
| 3 | `rotationY = 0` moved before the 1.0 stores | store order changes, diff +0x1a |
| 4 | Attempt 1 without `-mtune=xscale -fno-strict-aliasing` | prologue diff at +0x2 (rejected) |
| 5 | Early dead `rotationZ/rotationX = 0` stores after the 1.0 block | DSE removes them; same first diff +0x1b as 1 |
| 6 | In the full class of `Vehicle.cpp`: `basisX.X = basisY.Y = basisZ.Z = 1.0f` chained, `basis30 = Vector3(0, 1.5f, 0)` | 116 bytes; the three 1.0 stores are reversed, 1.0f still in r3 |

## Remaining difference

All stores, offsets, literals, calls and the frame match. The only
difference is register allocation of the constants. Retail materializes
`movs r3,#0` right after `1.0f` (r2), before the three 1.0 stores. A1 puts
`1.0f` in r3 and materializes 0 afterwards. Retail's zero constant therefore
exists before the 1.0 stores.

The basis stores follow the WCH order exactly with basisX=+0x48, basisY=+0x3c
and basisZ=+0x54. Miami's `rotationZ/X` (+0x78/+0x7c) stores sit late,
after the basis zeros, while `rotationY` (+0x80) comes first.

## Next hypothesis

An early dead zero store does not change allocation (attempt 5). The zero is
probably materialized by a construct before the 1.0 stores, such as a
zero-initialized temporary or a zero argument in the SetPosition vector
path. It could also be an artifact of different field types (int zero
stores). Try typed int zero members or a vector3d temporary with zero
components.

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 6.

Retail has the zero live before the three stores of 1.0: the zero gets r3 and 1.0 gets r2. In the saved form the zero is created after these stores. The source form that creates it earlier is not known.

Free recheck 2026-12-25 (not counted): `VehicleResetVehicle.cpp` in today's `Vehicle.cpp`: 116/116, 11 differing bytes.
