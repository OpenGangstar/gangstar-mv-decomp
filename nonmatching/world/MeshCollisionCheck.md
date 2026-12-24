# MeshCollision::checkCollision research

Inactive source for `_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE`
(0x2a27c1, 506 bytes). No credit. Adapted from WCH MeshCollision.cpp (matched there).
Flags: default Miami set. Externals: `triangle3d<float>::getIntersectionWithLine`
(0x2a27a5, defined just before this function), PLT `__aeabi_fcmpgt`, `__aeabi_fcmplt`,
`__aeabi_fsub`, `__aeabi_fmul`, `__aeabi_fadd`.

Miami layout: lowerX..upperZ at +8..+28, lengthSquared +32, rayDirection +36.

## Attempts (6)

1. WCH source verbatim (namespace glitch): the return-false block is placed at the end and needs far `b.n`. End-point loads are spilled. 0x218-sized.
2. A single `||` condition: worse.
3. `return d(start) < L && d(end) < L`: the early-check registers match; layout as in 1.
4. The same, wrapped in `if (intersect)`: no change.
5. `fromStart` / `toEnd` variables with `&&` return: worse, like 1.
6. **Kept source:** `bool result = false; if (intersect) result = ... && ...; return result;`. The block layout now matches retail exactly, prologue to epilogue. Only the tail differs: retail loads `line.end` X/Y/Z (r8+12..20) before the first `lengthSquared > fromStart` compare and keeps intersection.Y in r9; ours loads `line.end` after the compare and spills.

The harness also reports "unsupported external Thumb call relocation" for this unit. Retail reaches getIntersectionWithLine with a `bl` to a local definition. Dropping the WCH `__attribute__((weak))` on the declaration may be required.

## Next hypothesis

Keep variant 6, but compute the `line.end` difference (`intersection - line.end`, or a copied `const vector3df end = line.end`) before the `fromStart` compare inside the result assignment. Also remove the weak attribute.

## Diagnosis, worker r21-d24 (no attempt used)

The saved form was rebuilt unchanged (506 of 506 bytes) and its dumps were compared with retail. The remaining
difference is explained by two locals, `fromStart` and `toEnd`, computed inside
`if (getIntersectionWithLine(...))`, followed by `result = fromStart < lengthSquared && toEnd < lengthSquared`.
The full text is proposed in `rollout/r21/proposals/0x2a27c0.md` of the pool. It has not been compiled, because the
function is at its limit of 6 attempts.
