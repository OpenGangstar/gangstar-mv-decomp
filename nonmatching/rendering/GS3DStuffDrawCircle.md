# GS3DStuff::drawCircle: near match (6/6 attempts used)

Retail `_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE`,
Thumb 0x293019, 944 bytes. Zero credit. Source `GS3DStuffDrawCircle.cpp`,
reconstructed from Miami assembly.

Verified behaviour:
- Calls `Application::GetInstance()` and discards the result.
- step = 2*PI / (float)segments, via `__aeabi_ui2f` and `__aeabi_fdiv`.
- Builds eight octant-symmetric points for angle 0 (sinf(0)/cosf(0) fold to
  radius*0 and radius) at center.Z.
- `while (angle <= PI/4)`: angle += step; s = sinf(angle); c = cosf(angle);
  then s *= radius and c *= radius (both calls happen before both multiplies).
  It builds eight current points, draws eight `draw3DLineBuffered(previous_k,
  current_k, color)` lines and copies current to previous.
- The copy uses glitch `vector3d::operator=` (user-defined), so no address
  hoisting.
- PLT externals: sinf 0x27ef1c, cosf 0x27ebf8, `__aeabi_ui2f` 0x27e820,
  `__aeabi_fdiv` 0x27f0b4, fcmple, fmul, fadd, fsub.

Kept version: 944/944 bytes, 436/436 instructions. The only difference is
the operand order of one `__aeabi_fadd`, the X of current5/current7
`center.X + c`. Retail passes (c, center.X); ours passes (center.X, c).
Writing `c + center.X` changes nothing, because fold canonicalises the
operands by SSA version. Introducing sine/cosine temporaries had no effect;
a do-while is worse (434 instructions).

Next hypothesis: the commutative order depends on SSA numbering. The
original probably names the per-angle offsets differently (for example
`vector2df offset(sinf(a), cosf(a)); offset *= radius;`, or offsets computed
inside an inline helper that builds the eight points), giving `c` a lower
version than the center.X load.
