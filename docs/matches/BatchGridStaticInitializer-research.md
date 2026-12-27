# Static initializer of CCustomBatchGridSceneNode.cpp (0x2d41ac, 476 bytes)

## Update 2026-12-25: matched (r34-w1, attempts 2 and 3, 3 in total)

The static initializer (0x2d41ac, 476 bytes) is exact in unit `tu-batch-grid`. The source is `src/game/rendering/CCustomBatchGridSceneNode.cpp`, which now defines the file's twelve global objects
and `vHalf`. The unit uses `-fno-data-sections`; the evidence is in `UpdateBillboards-research.md`.

| Attempt | Form | Result |
|---|---|---|
| 2 | attempt 1 in the merged unit | 476 bytes, 4 differ: `vHalf` at offset 12 of the anchor instead of 8 |
| 3 | CreateCollisionCallbackWithSleep defined before CreateCollisionCallback | exact |

The cause is described in `CreateCollisionCallbackWithSleep-research.md`. `countcol` comes from CreateCollisionsList, which was an open extra without credit then and is matched since 2026-12-27.

The two stand-ins `initializeEmptyDequeMap` (0x2d3414, 70 bytes) and `allocateDequeNode` (0x2cf62c, 18 bytes) are verified local extras: their linked bytes equal the retail clones. They
earn no credit. The declarations `extern template ... ::~vector()` for the four vector types are inferred: retail's initializer refers to weak copies of these destructors that other
files own.

The rest of this file is the research history; statements there that the function does not match are out of date. The candidate
source named there has been removed.

Source: `BatchGridStaticInitializer.cpp`.

Status: nonmatching (the code agrees at object level; the integration is blocked). Attempts so far: 1.

## Result

Attempt 1 of 6 (r21-d13, 2026-12-24), compiled with the flags of `tu-batch-grid` and `-fno-data-sections`. This is an
object-level comparison; nothing was linked and no credit is claimed.

- The initializer has retail's size (476 bytes) and the same instructions. The 21 rows that differ are the
  literal pool words, which hold relocations in our object. The offset of `vHalf` from the section anchor (8) agrees.
- `initializeEmptyDequeMap` (70 bytes) and `allocateDequeNode` (18 bytes) have the same instructions as the two retail
  clones that they stand in for, at 0x2d3414 and 0x2cf62c.
- The global objects come in retail's `.bss` order. Their offsets are 4 bytes lower than in retail, because the static
  `count` of CreateCollisionCallbackWithSleep (0xaa5500, 4 bytes) is not in this source.

## The objects

| Address | Size | Object |
|---|---|---|
| 0xaa54ec | 4 | `count` of CreateCollisions |
| 0xaa54f0 | 4 | `countcol` of CreateCollisionsList |
| 0xaa54f4 | 12 | `glitch::ps::vHalf` |
| 0xaa5500 | 4 | `count` of CreateCollisionCallbackWithSleep |
| 0xaa5504 | 40 | `gCollisionSegmentHandles` |
| 0xaa552c | 40 | `g_collisionsWaiting` |
| 0xaa5554 | 40 | `g_createdCollisions` |
| 0xaa557c | 48 | `gMutexCreateCollision` |
| 0xaa55ac | 40 | `g_removedCollisionSegmentHandles` |
| 0xaa55d4 | 48 | `g_MutexRemovedCollision` |
| 0xaa5604 | 12 | `cellToProcess` |
| 0xaa5610 | 12 | `cellToDelete` |
| 0xaa561c | 12 | `segmentToProcess` |
| 0xaa5628 | 12 | `safeTextures` |
| 0xaa5634 | 12 | `newSafeCells` |
| 0xaa5640 | 40 | `g_criticalCollisions` |

## What blocks the integration

The unit needs `countcol` and the second `count` at their places in `.bss`. Both belong to functions that do not
match yet: CreateCollisionsList (0x2d161c) and CreateCollisionCallbackWithSleep (0x2d65f4). An open extra must have retail's
size (docs/BUILDING.md, "Open extras"), and our CreateCollisionsList has 4960 bytes instead of 4840. A made-up variable in
place of `countcol` would not be honest, so it was not tried.

When both functions have retail's size, the unit needs:

- `-fno-data-sections` in place of `-fdata-sections`, and one `.bss` entry in `local_data` at 0xaa54ec, 380 bytes, with
  the objects above (the exported ones marked `"global"`), as in `tu-spawn-point`;
- `static_initializer` {0x2d41ad, 476} and the `symbols` entry for the initializer;
- `external_globals` for `__dso_handle` and for the GOT slots of the objects and the destructors;
- `external_functions` for `glf::Mutex::Mutex()`, `__aeabi_atexit`, `std::allocator<void**>::allocate` (0x2d33cc)
  and `std::__node_alloc::_M_allocate`;
- `verified` local extras for the two stand-ins.

## Round 34 (r34-w1, 2026-12-25): nothing compiled, 1 in total

CreateCollisionsList does not have to match first. Its attempt 19 has exactly retail's size (4840 bytes, compiled as a copy of the unit with `-fno-data-sections`), and
`BatchGridCreateCollisionsList-form19.patch` turns the saved source into it. An uncredited function of retail's size may stand in the unit as an open extra (docs/BUILDING.md, "Open extras").
That gives `countcol` its place, and CreateCollisionCallbackWithSleep brings the second `count`.
