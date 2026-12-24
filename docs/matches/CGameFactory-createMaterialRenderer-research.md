# CGameFactory::createMaterialRenderer (0x2da65c, 340 bytes)

## Update 2026-12-25: matched

`CGameFactory::createMaterialRenderer` (0x2da65c, 340 bytes) is exact in `tu-cgame-factory`, together with every other
selected function of the unit. The function had six earlier attempts and five in this visit, eleven in all.

Retail keeps `driver` in fp and spills `this`, `database` and one address, `sp + 0x34`. This address is both the end of the
name array and the local database. IRA spills the value with the lowest cost, and a cost is eight times the summed block
frequencies of the uses. Reload then gives the spilled values their stack slots in the order of their frequencies.

Forms of this visit:

7. `strstr(...) || strstr(...)` written out in the name loop: 376 bytes, the found block moves out of line. The helper
   `usesName` is needed here, unlike in `CLightFactory::createMaterialRenderer`.
8. The sampler search as a helper `bindsSampler` that returns bool: 336 bytes. The helper's result is tested once and that
   test gets 29 percent, so the replacement block weighs less. The address still costs 1704 against 1656 for `driver`.
9. The original loop, with the condition `strstr(effect->name, "skybox") || !keep` stored in a bool first: 336 bytes, 2088
   against 1968. The base factory call then has 29 percent on the edge that leaves the condition.
10. 8 and 9 together: 340 bytes. `driver` gets fp. Only the three stack slots are permuted, because the address has a
    higher frequency than `this` and `database`.
11. As 10, with a null-check helper on `effect` in front of the base factory call. The call is no longer in the first block of
    its branch, so the condition gets 50 percent and the address the lowest frequency of the three: exact.

The null-check helper leaves no instruction, because `effect` has been dereferenced before. Whether retail had such a helper is
not known.

Data layout, which the match needs:

- The four names are "alphablend", "ocean", "water" and "gloweffects". Earlier sources had "light_car_light_00.bdae" in place
  of "alphablend" and another order.
- The array is addressed as the array of `GetFactoryFromName` plus 28 bytes. Both arrays therefore lie in one section and retail
  was built without -fdata-sections. `vHalf` and `mapTexMat` are adjacent in retail's .bss, which agrees.
- GCC emits `GetFactoryFromName`, `CLightFactory::createMaterialRenderer`, `CGameFactory::createMaterialRenderer` and
  `CLightFactory::createMaterial` in the reverse of their source order. With the source in the reverse of retail's address order,
  the literals ("car_texture" to "fog+lighting") and the two arrays come out in retail's order.
- The function is the key function of its class. Both factory vtables are now emitted here and were compared with retail word for
  word. `CGameFactory` overrides `createMaterial`.

## History before the match

Source: `CGameFactoryMaterialRenderers.cpp`, the whole `CGameFactory.cpp` translation unit with both
functions added. Build it as `src/game/rendering/CGameFactory.cpp` with the flags of unit
`tu-cgame-factory`, but with `-fno-data-sections`: retail addresses both name arrays from one anchor
(`C.1814` and `C.1814 + 0x1c`). The named strings then need explicit section attributes, which the
source has. `-fstack-protector` changes nothing in these two functions.

`CLightFactory::createMaterialRenderer` has been matched, see
`docs/matches/CLightFactory-createMaterialRenderer-research.md`. The source still holds its earlier form.

## CGameFactory: 336/340, 19 of 147 instructions differ

- Retail keeps `driver` in fp and spills the address `sp + 0x34`, which is both the end of the name
  array and the local database. The object does the opposite. This is the same preference for `driver`.
- With only this function added (without CLightFactory's), the object is 340 bytes and the parameter
  loop also matches. With both, that loop compares `cmp r0, r3; bgt` instead of `cmp r3, r0; blt`.

## What matters

- An inline helper that tests a name against both the effect name and the technique gives retail's
  branch layout. The plain `||` moves the found block out of line.
- `getParameterCount()` and `getParameter(i)` accessors give retail's base plus offset loop.
- CLightFactory calls the base factory in an `else` arm as well as at the end; the compiler merges
  the calls and leaves the `isCar` test inline.
- CGameFactory's function has to precede `GetFactoryFromName` in the source for the array order.

## Forms tried for the register choice (all without effect)

A sampler-test helper, a helper that builds the effect from a file (drops the renderer copy), a
name-loop helper (worse), a reference to the parameter, a skybox helper, a helper for the sampler
count, nested tests, a `switch`, and an inverted test with an early return (worse).

CGameFactory's function is the key function of its class. The source declares all virtual functions of
`CColladaFactory` in retail vtable order for that reason.

## Diagnosis, round 21 (r21-d13, no new attempt)

The saved forms were compiled unchanged and give the sizes above (312 of 312 and 332 of 340 bytes). IRA's priorities
explain the registers in both functions. For these values the dumps fit a spill cost of 8 times the reference frequency,
plus the part of 8 times the hard-register reference frequency that exceeds 16 times the frequency of the calls crossed.

- CGameFactory: `driver` has 1520 and the address of the local environment 1912. Retail has `driver` above it.

No source form with these frequencies is known, so there is no proposal.

Free recheck 2026-12-25 (not counted), `CGameFactory::createMaterialRenderer` (0x2da65c): `CGameFactoryMaterialRenderers.cpp` in today's `tu-cgame-factory`: 332/340, 242 differing bytes.
