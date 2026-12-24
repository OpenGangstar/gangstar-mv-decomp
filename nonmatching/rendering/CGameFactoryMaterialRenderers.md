# createMaterialRenderer of CLightFactory (0x2da524, 312 B) and CGameFactory (0x2da65c, 340 B)

Source: `CGameFactoryMaterialRenderers.cpp`, the whole `CGameFactory.cpp` translation unit with both
functions added. Build it as `src/game/rendering/CGameFactory.cpp` with the flags of unit
`tu-cgame-factory`, but with `-fno-data-sections`: retail addresses both name arrays from one anchor
(`C.1814` and `C.1814 + 0x1c`). The named strings then need explicit section attributes, which the
source has. `-fstack-protector` changes nothing in these two functions.

This supersedes `LightFactoryCreateMaterialRenderer.cpp`.

## CLightFactory: 312/312, 13 of 133 instructions differ

All differences are one register choice. Retail keeps `driver` in r7, `database` in sl and the address
of the local renderer in r8; the object keeps `database` in r7, `driver` in sl and the address in r7.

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

- CLightFactory: `this` and `database` have 3536, `driver` has 3376. `driver` is pushed first and ends in sl. Retail's
  order needs `driver` above `this` above `database`. `driver` would win if the calls it crosses in the name tests had a
  frequency of about 169 instead of 118. The order of `this` and `database` would still be open, because
  equal costs give `database` first.
- CGameFactory: `driver` has 1520 and the address of the local environment 1912. Retail has `driver` above it.

No source form with these frequencies is known, so there is no proposal.

Free recheck 2026-12-25 (not counted), `CLightFactory::createMaterialRenderer` (0x2da524): `CGameFactoryMaterialRenderers.cpp` in today's `tu-cgame-factory`: 312/312, 79 differing bytes.

Free recheck 2026-12-25 (not counted), `CGameFactory::createMaterialRenderer` (0x2da65c): `CGameFactoryMaterialRenderers.cpp` in today's `tu-cgame-factory`: 332/340, 242 differing bytes.
