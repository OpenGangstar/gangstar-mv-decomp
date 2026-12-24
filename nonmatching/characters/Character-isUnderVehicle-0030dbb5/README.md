# Character::isUnderVehicle() const — nonmatching

- Target: `_ZNK9Character14isUnderVehicleEv`, Miami Thumb 0x30dbb5, 432 bytes.
- Source: `CharacterIsUnderVehicle.cpp`, reconstructed from Miami retail assembly (no WCH counterpart).
- Externals: `Vehicle::getCollisionRect(vector3d<float>*, float)`, fsub, fmul and fcmplt.

## Decoded behaviour

1. If the vehicle at +0x560 is null, return false.
2. Fill four corners with `getCollisionRect(corners, 50.0f)`.
3. Get `p = GetPosition()`.
4. For each edge `(c0,c1)`, `(c1,c2)`, `(c2,c3)` and `(c3,c0)`, compute `(p.Y-a.Y)*(b.X-a.X) - (p.X-a.X)*(b.Y-a.Y)`. Return false as soon as any edge result is `< 0`; otherwise return true.

## Status

Instruction selection and operation order match. The remaining difference is the register assignment of the hoisted corner loads:

- Retail: `p.Y`→sl, `c0.Y`→r6, `c0.X`→sb, `c1.X`→r7, `c1.Y`→r8.
- Kept source (attempt 5, 436 bytes): `p.Y`→sb, `c0.X`→r6, `c0.Y`→r7, `c1.X`→r8, `c1.Y`→sl.

## Attempts (pool round 2026-12-15, worker audio)

1. `edgeSide(const Vector3&, ...)` on `corners[i]` directly: loads are not hoisted. 436 bytes.
2. Named copies a–d with the implicit copy constructor: loads are hoisted, but register and slot order differ. 436 bytes.
3. By-value `edgeSide` parameters: same as attempt 1.
4. Explicit member-wise copy constructor plus named copies a–d: **432 bytes, same size as retail**. The load order differs (`c0.X` is loaded before `p`). The first difference is at +0x48.
5. The same as attempt 4, plus a named copy of `position`: the load order now matches, but the register choice differs. 436 bytes. This is the kept source.
6. By-value parameters with the explicit copy constructor: 428 bytes.

## Next hypothesis

Retail allocates `c0.Y` before `c0.X`. Try explicit float locals in retail load order (`px, py, y0, x0, x1, y1, ...`), or an `edgeSide` that takes scalars. Start from the attempt 4 form, which has the same size.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

Retail computes the vector differences `position - corners[i]` before the edges. GCC's sink pass moves float subtractions into the
block that uses them, but not loads, so all corner loads stay at the top, in the order p.X, c0.X, p.Y, c0.Y. Form proposed (high for the
registers, medium overall).
