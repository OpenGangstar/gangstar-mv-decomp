# TU rollout batch 31

The thirty-first batch, after [batch 30](tu-batch-30.md). It adds 9 functions (8,994 bytes) to 8 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x297a44` | `GS3DStuff::load(int, int&)` | GS3DStuff.cpp | 5176 |
| `0x34cba0` | `Vehicle::collision(glitch::core::vector3d<float>, int, Vehicle*)` | Vehicle.cpp | 1222 |
| `0x2d4414` | `CCustomBatchGridSceneNode::buildMaterialList()` | CCustomBatchGridSceneNode.cpp | 840 |
| `0x2e4f58` | `Mission::update(int)` | Mission.cpp | 648 |
| `0x28125c` | `GetMemMgr()` | memory.cpp | 348 |
| `0x314b58` | `grabAllInOne(char const*)` | Character.cpp | 332 |
| `0x3727c8` | `global constructors keyed to .._sources_Debug_DebugConsole.cpp` | DebugConsole.cpp | 196 |
| `0x372d7c` | `appPause` | Android_app.cpp | 148 |
| `0x2816d0` | `global constructors keyed to .._sources_Utils_memory.cpp` | memory.cpp | 84 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- An object comparison masks call targets. `buildMaterialList` calls `strstr` in retail, and all 22 earlier forms called `strcmp`. The
  wrong callee also changes the code, because a tested pointer result has a branch estimate and an `int` result has none.
- A test through the member pointer conversion of boost's `intrusive_ptr` weighs the null side at 28%, a plain pointer test at 15%
  (`GS3DStuff::load`).
- Reload rotates its scratch registers, so the register of a reload shows the order of the loads in the source (`GS3DStuff::load`).
- When a flag is set from a condition with a call and then threaded, negating the condition and exchanging the arms exchanges the two block
  frequencies (`Vehicle::collision`).
- A search helper that returns an index instead of the object lets the compiler reuse the loop's pointer (`grabAllInOne`).
- A comparison of an `int` accessor with zero gives an estimate that a plain test does not have (`GetMemMgr`).
- The string pool follows GCC's output order of the functions, which can be the reverse of the source order (`memory.cpp`).

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments or the research notes mark it:

- Two static trace levels that are never written, `s_textTraceLevel` (`Mission::update`) and `s_pauseTraceLevel` with its `case 0`
  (`appPause`). GCC removes both tests, and only their effect on the branch estimates agrees with retail. This is the weakest evidence in
  the batch.
- Helpers without a retail symbol: `isTextOver` (`Mission::update`), `getVelocity` (`Vehicle::collision`), `findFreeAllInOne`
  (`grabAllInOne`), the base class `MemMgrState`, `ReserveArenas` and `isDlMallocEnabled` (`GetMemMgr`).
- Tests that leave no code: the second null test of `other` in `Vehicle::collision` and the comparison with zero in `Mission::update`.
- The form of the null test in `CTextureManager::getName`, as `GS3DStuff::load` inlines it.
- The names of the string arrays in `GS3DStuff.cpp`, `Android_app.cpp` and `CCustomBatchGridSceneNode.cpp`.

`GS3DStuff::load` calls a compiler clone of a library constructor at `0x29756c`. A `noinline` constructor stands in for it. It is verified as a
local extra and gets no credit. The same holds for the empty clone at `0x3727c4` that the initializer of `DebugConsole.cpp` calls.

## Compiler flags

`tu-memory` and `tu-debug-console` use `-fno-data-sections` instead of `-fdata-sections`, because retail addresses the data of each file from
one `.bss` block. `tu-debug-console` also uses `-finline-limit=72`. That value is inferred: retail's initializer calls a string helper that
the default limit inlines. All other functions of both units stay identical.

## Totals

The 8 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 30.
`record` verified 7,959/8,016 game functions, 821,372/915,850 code bytes (89.68%) and 256/67,204 data bytes, with no mismatches.
