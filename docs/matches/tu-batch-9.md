# TU rollout batch 9

The ninth batch after [batch 8](tu-batch-8.md). It adds 29 functions to 11
existing translation units. No unit, shared header or
verification rule changes. `tu-gs3dstuff` gains `-finline-limit=80`.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| Vehicle.cpp | `tu-vehicle` | 168 | 9 |
| MiniMap.cpp | `tu-mini-map` | 9 | 8 |
| AnalogStick.cpp | `tu-analog-stick` | 24 | 2 |
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 18 | 2 |
| SlideControl.cpp | `tu-slide-control` | 10 | 2 |
| CCustomBatchGridSceneNode.cpp | `tu-batch-grid` | 24 | 1 |
| Character.cpp | `tu-character` | 244 | 1 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 131 | 1 |
| Helicopter.cpp | `tu-helicopter` | 36 | 1 |
| Metro.cpp | `tu-metro` | 25 | 1 |
| Trail.cpp | `tu-trail` | 13 | 1 |

## Totals

`record` verified 7,445/8,045 game functions, 588,854/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 29 functions and
20,350 code bytes more than batch 8.
