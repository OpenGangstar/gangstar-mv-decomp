# Vehicle::getClosestEntryPoint research

Inactive source for `_ZN7Vehicle20getClosestEntryPointERK9Character`
(0x346c51, 312 bytes). No credit. No WCH counterpart.
Flags: default Miami set (`-O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`).
Externals: `glitch::scene::ISceneNode::getAbsolutePosition() const`
(0x3e95a0), PLT `__aeabi_fsub`, `__aeabi_fmul`, `__aeabi_fadd`,
`__aeabi_fcmpgt` (0x27e838).

## Attempts (7; one over the 6-attempt budget)

1. Plain irr-style vector3d with no copy constructor: vectors scalarised, 127/141 instructions.
2. Add an irrlicht-style user copy constructor and operator=: the vectors stay in memory and the Z stores are retained, 157/141.
3. Compute both squared distances before the two `canEnterFromSide` calls: 141/141. Only the return register (r0 vs r4) and two branch offsets differ.
4. A `result` variable with an `if (leftOpen)` block: layout inverted.
5. A `result` variable over the whole function (kept source): same as 3.
6. `canEnterFromSide` returning int: worse, the compare tail is restructured.
7. Assigning the second call directly to `result`: worse, the layout changed.

## Remaining difference

Retail keeps the return value in r4. That register holds the side-1 call result, and is reused for the constants 0/1/2, with a final `adds r0, r4, #0`.
Ours materialises the constants in r0. The instruction stream is otherwise identical.

## Next hypothesis

The return type may be an enum or another non-int type, so the phi with the bool call result is coalesced. Alternatively, the side-1 result may be stored in an `int`-typed local while the virtual still returns bool.
