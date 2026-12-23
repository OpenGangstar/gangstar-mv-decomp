# TU rollout batch 13

The thirteenth batch after [batch 12](tu-batch-12.md). It adds 17 functions to 9
existing translation units. No unit, shared header or
verification rule changes.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| AnalogStick.cpp | `tu-analog-stick` | 32 | 8 |
| ASprite.cpp | `tu-asprite` | 45 | 2 |
| CStreamTextureManager.cpp | `tu-c-stream-texture-manager` | 13 | 1 |
| FileManager.cpp | `tu-file-manager` | 24 | 1 |
| MeshCollision.cpp | `tu-mesh-collision` | 4 | 1 |
| Message.cpp | `tu-message` | 23 | 1 |
| MissionConditionStayBetween.cpp | `tu-mission-condition-stay-between` | 13 | 1 |
| SoundManager.cpp | `tu-sound-manager` | 71 | 1 |
| menufx.cpp | `tu-menufx` | 115 | 1 |

## Totals

`record` verified 7,549/8,045 game functions, 615,012/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 17 functions and
3,856 code bytes more than batch 12.
