# Character::calculateRotation(float, float) — nonmatching

- Target: `_ZN9Character17calculateRotationEff`, Miami Thumb 0x313661, 412 bytes.
- Returns a `glitch::core::quaternion` through sret (r0); `this` is in r1. Only the first float is used.
- Source: `CharacterCalculateRotation.cpp`, reconstructed from Miami retail assembly (no WCH counterpart).
- Externals:
  - `CameraManager::getInstance` and `CameraManager::getPosition`.
  - `vector3d<float>::normalize`.
  - `quaternion::set(float,float,float).clone.1` at 0x313269, declared through an asm label.
  - The two `quaternion::operator*` overloads.
  - `Character::isLocked`.
  - fsub, fmul, fadd, fcmpgt and fcmplt.

## Decoded behaviour

1. `dir = normalize(GetPosition() - camera position)`.
2. `side = normalize((-dir) x (0,0,1))`.
3. `q = set.clone.1(angle)`.
4. `t = -dot(side, q * GetFront()) * (byte 0x674 ? -1 : 1)`.
5. If `isLocked()`, clamp `t` to [-0.1, 0.1].
6. Return `sceneNode->getRotation() * set.clone.1(t)`.

## Status

The compiled output is 400 bytes (kept source) against 412. The best alignment was 388 bytes, from an explicit expanded cross product. Remaining differences:

1. Cross-product operand form. Retail computes these three components:
   - `fadd(-Y, Z*0)`
   - `fadd(X, (-Z)*0)`
   - `fadd((-X)*0, Y*0)`
   It does not common-subexpression-eliminate `(-Z)*0`, and it hoists the 0x80000000 constant into sl.
   Every source form tried produced either `fsub` forms or a shared `(-Z)*0`:
   - `(0,0,1).cross(dir)`
   - `-dir.cross(up)`
   - `(-dir).cross(up)`
   - Written-out components
2. Retail keeps `angle` in fp and sret in sb, and saves r8–fp: 4 high registers and a 0x64 frame. The compiled output uses one fewer high register.
3. Retail places the `t < -0.1` test out of line after the epilogue.

## Attempts (pool round 2026-12-15, worker audio)

1. Base source with `(0,0,1).cross(dir)`: 388 bytes.
2. Explicit `vector3d::operator=` so that the normalized result stays in registers: this fixed the post-normalize copy, 376 bytes.
3. `-(dir.cross(up))` using unary `operator-`: 396 bytes.
4. `(-dir).cross(up)`: 400 bytes. The operand signs now match, but `fsub` is used and `(-Z)*0` is shared. This is the kept source.
5. Written-out components: GCC refolds `-Y + Z*0` into `Z*0 - Y`. 388 bytes.

## Next hypothesis

The `fadd` forms suggest that the negated vector and the cross product meet in a context where fold sees `a - (-b)`. Possibilities include a member such as `getHorizontalNormal()`, or a cross product that takes `p` by value with a negated copy constructor. Also try passing `angle` through an extra local to get the fp allocation.
