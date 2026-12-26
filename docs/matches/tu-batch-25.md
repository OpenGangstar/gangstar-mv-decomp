# TU rollout batch 25

The twenty-fifth batch, after [batch 24](tu-batch-24.md). It adds 3 functions (1,776 bytes) to 3 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2e3924` | `SideMission::update(int)` | SideMission.cpp | 804 |
| `0x3509a8` | `CameraManager::enterMode(int, LevelObject*, float, int)` | CameraManager.cpp | 524 |
| `0x35615c` | `MenuManager::preloadGlyphs(bool)` | MenuManager.cpp | 448 |

## Diagnosis before one compile

Four near misses were diagnosed from compiler dumps of unchanged sources. The project owner then allowed one compile of one new form
of each. Three matched:

- [SideMission::update](SideMission-update-research.md): both positions of the distance test are temporaries, not named locals. GCC then
  keeps a spill store ahead of the next load from the vector. The unit now uses `-fstack-protector`; its other functions stay exact.
- [CameraManager::enterMode](CameraManager-enterMode-research.md): the blend branch comes first in the source. Reload hands out scratch
  registers in rotation in source order, even when the final block layout is the same.
- [MenuManager::preloadGlyphs](MenuManager-preloadGlyphs-research.md): `s_GlypOptimizerData` is const, as its retail section shows. A load
  from a const table does not depend on stores.

`Weapon::AOEDamage` missed (760 of 768 bytes). The earlier form with 14 differing bytes stayed the best one until
round 50 matched the function; see `docs/matches/WeaponAOEDamage-research.md`.

## Totals

The 3 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 24.
`record` verified 7,750/8,016 game functions, 684,214/915,850 code bytes (74.71%) and 256/67,204 data bytes, with no mismatches.
