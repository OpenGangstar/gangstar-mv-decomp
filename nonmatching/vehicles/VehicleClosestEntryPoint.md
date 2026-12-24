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

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 7. Two compiles of a small snippet that resembles the end of the function may count as attempts (total 9).

If the virtual in slot 75 returns `bool`, assigning it to an `int` creates a second pseudo, which takes r0. Retail uses one. The proposal declares `isDoorClear` as `int` and assigns the second call directly to `result`.

## Round 21: the approved extra attempt (attempts so far: 10)

The count is the 7 above, 2 compiles of a round 21 snippet that resembles the end of this function (a borderline case,
counted here to be safe; without them the total is 8), and this one. The user approved one compile of a form in which
`isDoorClear` (slot 75, +300) returns `int` and the second call's result is assigned directly to `result`.
Patch against the unit's source: `VehicleClosestEntryPoint-10.patch`.

Compiled inside `tu-vehicle` with the unit's flags: 314 bytes and 2 of padding, retail has 312. 65 bytes differ outside
relocated fields. The other 174 compared functions, including `isDoorClear` itself, keep their bytes with the `int` return type.

- As predicted, the second call's result, its test and the constants 0, 1 and 2 now share r4, and the final
  `adds r0, r4, #0` appears.
- New difference: the order of the two tests. Retail multiplies and adds first, compares the distances (0x116
  `cmp r0, #0; bne`) and then tests the second call (0x11a `cmp r4, #0; beq`). Ours tests r4 first (0xd0 `cmp r4, #0; bne`),
  right after the four subtractions, and only then multiplies, adds and compares the distances.
- That changes the layout: ours has `movs r4, #2` and the epilogue directly after the test of r4, and the
  rest of the distance code behind the epilogue. It ends with `movs r4, #1` before `cmp r0, #0`. Retail
  ends with `movs r4, #1`, the epilogue, and the block of 2 behind it.

What is left is the order of the two operands of `leftDistance > rightDistance || !result`. Slot 31 of Character
(+124) is `getBody()`; the saved source calls it `getEntryKind`.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: 10. Attempt 10 and the older standalone form were rebuilt unchanged. `VehicleClosestEntryPoint-10.patch` still applies but no longer
compiles in the current `Vehicle.cpp`, where `getBody()` returns `b2Body*`; it was rebuilt with the file of commit e1b5ce96.
`!result` with an `int` is a comparison, so GCC turns `||` into `|` without a branch, and `reassoc1` puts the operand with the higher
rank, `result == 0`, first. Proposed (medium to high): keep `leftDistance > rightDistance` in a bool, so that `||` stays two branches.
Not compiled.
