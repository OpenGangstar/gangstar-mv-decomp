# triBoxOverlap research

## Update 2026-12-25: matched

Attempt 7 is byte-exact (2068 bytes) in `src/game/world/PhysicAttributes.cpp`. It is the form that the round 21 note below
predicted: the unit's own `vector3d`, `normal = e1.crossProduct(e0)`, and the minimum and maximum of a box axis computed by a static
inline function that returns both through reference parameters.

Because `min` and `max` have their address taken until that function is inlined, they get their SSA versions after all other values.
That swaps every compare with them, also in the nine edge axis tests, so those tests use the published form
`min > rad || max < -rad`. The two missing spill slots and the order of the stores to `normal` were consequences of the same changes and
of the explicit `operator=` of the unit's `vector3d`.

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for `_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_`
(0x2a3b5d, 2068 bytes). No credit. Reconstructed from Miami retail assembly;
it is the public Akenine-Moller tribox3 test on `glitch::core::vector3d<float>`.
Externals: `planeBoxOverlap` (0x2a3a45, matched by misc-2), PLT
`__aeabi_fsub`, `__aeabi_fmul`, `__aeabi_fadd`, `__aeabi_fcmplt`, `__aeabi_fcmpgt`.

Kept source compiles to the retail size (2068) with the same call sequence,
operand order of every libcall in the nine edge-axis tests, and the same
block layout. Remaining diff (362 normalized lines) is frame size and
register/spill allocation: retail `sub sp, #116` (normal at sp+88, v0 at
sp+100, spills 0..87), ours `sub sp, #108` (two spill slots fewer). The
FINDMINMAX x2 compares and the final box-axis compares are also swapped:
retail `fcmplt(x2, min)`, `fcmpgt(x2, max)`, `fcmplt(hs, min)`; ours
`fcmpgt(min, x2)`, `fcmplt(max, x2)`, `fcmpgt(min, hs)`.

## Attempts (6)

1. Const locals initialised from `operator-`, `crossProduct`, standard macros: size match, frame 108, no hoisted &normal.
2. SUB/CROSS macros writing through `operator[]`: hoists &v0/&normal like retail, but v0 stores not delayed; size +10.
3. Declared-at-top locals assigned with `operator-` and `crossProduct`: hoisting and delayed v0 store as retail (386 lines).
4. `rad` computed before the min/max `if`: much worse (924), not sunk.
5. **Kept:** AXISTEST rad check written `rad < min || -rad > max`: matches the retail `fcmplt(rad, min)` (362 lines).
6. FINDMINMAX as a by-value inline function plus `boxhalfsize[i] < min`: AXISTEST `-rad > max` compares flipped, 522 lines.

## Next hypothesis

The x2/box compare order suggests x0..x2 get SSA names before the min PHI
in retail. Try explicit `float` locals for the vertex components loaded
before FINDMINMAX (keeping the macro), and look for the source of the 8-byte
larger frame (an extra live float such as a stored `axis` or `p1`).

## Round 21 (r21-d2, no attempt used)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

This function calls `crossProduct` too, so the named form should be part of the next attempt. Its effect here was not
examined, and it does not explain the frame size by itself. Attempts: 6 of 6.

## Round 21 (r21-d14, no attempt used)

The saved form was compiled again unchanged (standalone: 2064 bytes with its pool against 2068, frame 108 against 116).

**The cross product is the unit's own version.** Retail computes, with one `fadd` per component:

- X: `-e0.Y * e1.Z + e0.Z * e1.Y`
- Y: `-e0.Z * e1.X + e0.X * e1.Z`
- Z: `e1.Y * -e0.X + e0.Y * e1.X`

This is `e1.crossProduct(e0)` with the `vector3d::crossProduct` that PhysicAttributes.cpp already has (the one with negated operands).
The saved form uses the textbook formula with `fsub` and `e0.crossProduct(e1)`, which has the opposite sign. This part is read directly
from the listing. `-e0.Z` is the value that the first Y axis test already computed, and retail keeps it on the stack from there to the
cross product (stored at sp+0x14 at offset 0x156). That is one more long-lived value, so it probably accounts for at least one of the
two missing spill slots. The second one is not accounted for.

**The swapped compares.** GCC puts the operand with the lower SSA version first. Retail has the third vertex and the box size before
the minimum and maximum, so there the minimum and maximum have the later versions. An unrelated snippet shows one source of this: a
local that a static inline function changes through a reference is in memory during the first SSA pass and gets its versions only after
that function is inlined, and a later compare with an older value is then swapped. The same code without the function keeps the order.
Attempt 6 used a function that takes its arguments by value, which does not have this effect.

Next form, not compiled because the limit is reached: attempt 5 inside the unit, with the unit's `vector3d`,
`normal = e1.crossProduct(e0)`, and FINDMINMAX as

    static inline void findMinMax(float x0, float x1, float x2, float& min, float& max)
    {
        min = max = x0;
        if (x1 < min) min = x1;
        if (x1 > max) max = x1;
        if (x2 < min) min = x2;
        if (x2 > max) max = x2;
    }

Predicted: the three cross product sums and the compares of the third vertex and the box size agree. Not predicted: the second spill
slot, the order of the first two edge components (retail computes v1.X, v2.X, e0.X and stores later), and whether the vertex components
still get versions below those of the minimum, because the function may also be inlined early. For these reasons there is no separate
proposal file. Attempts: 6 of 6.

Free recheck 2026-12-25 (not counted): `TriBoxOverlap.cpp` in today's `tu-physic-attributes`: 2076/2068 bytes, 580 differing bytes.
