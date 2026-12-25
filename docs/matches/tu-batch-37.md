# TU rollout batch 37

The thirty-seventh batch, after [batch 36](tu-batch-36.md). It adds 4 functions (2,144 bytes) to 2 existing translation units. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2b02bc` | `PhysicAttributes::AddCollisionForTri(unsigned short, unsigned short, glitch::core::vector3d<float>, unsigned short, unsigned short, unsigned short)` | PhysicAttributes.cpp | 1020 |
| `0x2a6fc4` | `ManagedBroadPhasePair::isIntersectingZ()` | PhysicAttributes.cpp | 472 |
| `0x3369c4` | `Boat::_updateWaterSound()` | Boat.cpp | 464 |
| `0x2a6794` | `CappingCollisionManager::arrange(b2Shape*, b2Shape*)` | PhysicAttributes.cpp | 188 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Source that only steers the compiler

Two functions contain calls of an empty function, `trace(PhysicTrace<int>::event)`, two in each. The calls leave no code in the binary. They
give GCC the branch estimates that retail's block order and registers need. **Retail does not show these statements, and they are probably
not the original source.** The compiled bytes are identical to retail. The source marks them as inferred.

- `ManagedBroadPhasePair::isIntersectingZ`
- `CappingCollisionManager::arrange`

A more natural source with the same bytes should replace them if one is found. The other two functions have no such statements.

## Other inferred source

- `ManagedBroadPhasePair::isIntersectingZ`: the helper `isWaterSegment` with its separate returns.
- `CappingCollisionManager::arrange`: the helper `hasBatchSegment` with its null test and separate returns.
- `PhysicAttributes::AddCollisionForTri`: the helper `isWallCandidate`.
- `Boat::_updateWaterSound`: the helper `isDrivenByPlayer`.

## Findings that a match proved

- A condition with an inline `bool` helper becomes a flag and a second test. When GCC threads all edges into that test, the block that is kept
  has only the frequency of its first incoming edge. Separate `return false` statements in the helper decide which edge that is
  (`isIntersectingZ`, `arrange`).
- A helper call inside one `&&` condition stores the result in a flag. The body keeps its estimate of 50% while its first block falls to the
  frequency of the real path. Natural forms that were excluded with the frequencies of an older condition have to be checked again after such
  a change (`Boat::_updateWaterSound`).
- `variable * call()` changes its operand order only when a later pass folds the statement again and the variable has the lower SSA version
  (`Boat::_updateWaterSound`).
- The order of natural statements solved `AddCollisionForTri`: a vector that is not const, `normalize()` directly behind the area test, and
  one early return in front of the call.

## Totals

The 2 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 36.
`record` verified 8,007/8,016 game functions, 890,662/915,850 code bytes (97.25%) and 256/67,204 data bytes, with no mismatches.
