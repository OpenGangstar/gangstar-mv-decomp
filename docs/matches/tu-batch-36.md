# TU rollout batch 36

The thirty-sixth batch, after [batch 35](tu-batch-35.md). It adds 6 functions (23,326 bytes) to 4 existing translation units. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x341c20` | `Moto::UpdatePhysic(float)` | Moto.cpp | 8260 |
| `0x2aab18` | `ContactListener::Persist(b2ContactPoint const*)` | PhysicAttributes.cpp | 6116 |
| `0x2b1204` | `PhysicAttributes::IntersectSegmentWithHeightMap(PhysicInfo&, glitch::core::plane3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)` | PhysicAttributes.cpp | 4542 |
| `0x311734` | `Character::pollForCover()` | Character.cpp | 2616 |
| `0x2dfe48` | `CStreamTexture::loadPVRTexture(int&)` | CStreamTexture.cpp | 1376 |
| `0x2b0910` | `PhysicAttributes::UpdateDynamicCollisions()` | PhysicAttributes.cpp | 416 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Source that only steers the compiler

Five functions contain statements that leave no code in the binary, or that are arranged only for the compiler. They give GCC the branch
estimates or the internal numbering that retail's block order, registers or stack slots need. **Retail does not show these statements, and
they are probably not the original source.** The compiled bytes are identical to retail. The source marks them as inferred.

| Function | Statements |
|---|---|
| `Moto::UpdatePhysic` | `getHandbrakeAmount()`, a `float` that `getHandbrake()` converts to `int`, and an empty constructor |
| `ContactListener::Persist` | calls of an empty function, an empty constructor, a second test of `climb1` and `climb2`, `canPlayerClimb` as a template with one instance for each side |
| `PhysicAttributes::IntersectSegmentWithHeightMap` | a second loop counter that always equals the first |
| `Character::pollForCover` | four calls of an empty function, a template helper with the struct `Edge` |
| `CStreamTexture::loadPVRTexture` | always-true tests of `!gUsePvrtc` and `faces`, an empty function, an empty object |

A more natural source with the same bytes should replace them if one is found.

## Other inferred source

- `Moto::UpdatePhysic`: `getWheel()`, `getDrag()` and two named dot products.
- `ContactListener::Persist`: the helpers `getHeight`, `makeLine`, `isClimbable` and `checkedObject`, and the override
  `Character::getBoundingBox`.
- `Character::pollForCover`: the names and the split of `canUseAsCover`, `resetCover`, `toVector3d`, `applyCover` and `setEdge`.
- `PhysicAttributes::UpdateDynamicCollisions`: the helper `triangleVertex`.

## Declarations that keep neighbours identical

GCC numbers all declarations of a file. These numbers can decide the order of two values in another function. Three changes keep functions
that were matched before identical:

- `PhysicAttributes.cpp`: the unused members `empty()` of the vector view (`GetNextRandomPos`) and `aabbox3d::getExtent()`
  (`GetRandomDestination`).
- `CStreamTexture.cpp`: the declaration of `s_bufferSize` stands in front of `g_buffer` (a constructor of `CStreamTexture`).

## Findings that a match proved

- PHI nodes are inserted in the order of a hash table that is indexed by declaration number modulo a prime.
- Retail's spill slots reveal its block frequencies. A simulator of the slot order led to the match of `ContactListener::Persist`.
- A flag that is tested twice halves the frequency of the whole body (`Persist`).
- Soft-float sums and products print the operand with the lower SSA version first (`Moto::UpdatePhysic`, `Persist`).
- An early return of a late-inlined helper counts as such (39%) only when the failed test leads straight to the return block and that block
  is not the next one (`pollForCover`).
- A condition with inline calls that is joined by `||` becomes a `bool` with an estimate of 50%. Named values avoid it
  (`Moto::UpdatePhysic`).

## Totals

The 4 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 35.
`record` verified 8,003/8,016 game functions, 888,518/915,850 code bytes (97.02%) and 256/67,204 data bytes, with no mismatches.
