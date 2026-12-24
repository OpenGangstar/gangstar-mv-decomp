# triBoxOverlap research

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
