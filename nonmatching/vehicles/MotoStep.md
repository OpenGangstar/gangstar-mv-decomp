# Moto::step

- Symbol: `_ZN4Moto4stepEv`, retail `0x3448e8`, 2228 bytes, TU `Moto.cpp` (unit `tu-moto`).
- Status: near match after 6 measured attempts. No credit is claimed.
- Best form (`MotoStep.cpp`, attempt 4): 2228 bytes, `non_reloc_diff=2`, 941 of 941 instructions line up.

## Remaining difference

In the second `flatForward` computation, the negated front ground height is spilled to `sp+4`; retail
spills it to `sp+8` (instructions `0x64e` and `0x666`). Everything else is equal.

## How to compile it

`src/game/vehicles/Moto.cpp` already has the declarations. Insert the file's functions before
`Moto::Moto()`, remove `rotateRight90`, and let `stepPhysic` call
`right.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f))` directly. `stepPhysic` was still exact in that form.
Replace the `rotateRight90` local extra with the clone that GCC then creates.

## Forms tried for the ground vector

| Attempt | Form | Size | non_reloc_diff |
|---|---|---:|---:|
| 1 | first full version | 2212 | 1538 |
| 2 | wheel position first in the sum; two temporaries, `-Vector3(...) + Vector3(...)` | 2228 | 1304 |
| 3 | two named vectors, `-frontGround + rearGround`; named load variables | 2240 | 516 |
| 4 | named vector built from negated components, rear components read directly | 2228 | 2 |
| 5 | `frontGround = -Vector3(...)`, rear components read directly | 2232 | 507 |
| 6 | copy of the wheel position, then `Z` replaced, then negated | 2232 | 506 |

Attempt 3 also used `quaternion(x, y, z)` for the body pitch; retail needs `quaternion(Vector3(x, y, z))`.
