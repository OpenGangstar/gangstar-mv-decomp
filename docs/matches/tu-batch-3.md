# TU rollout batch 3

The third batch of the translation-unit rollout, after
[batch 2](tu-batch-2.md). 12 more retail translation units have one
`miami_tu_v1` unit and one source file each, built with got-tools v3.7.8. They
hold 231 functions, 25 of them newly verified, and retire 85 legacy units. The
repository goes from 576 units to 503.

The CCustomBatchGridSceneNode.cpp unit from batch 2 also gains a byte-verified
stand-in for its local `resize` clone. That stand-in earns no credit.

Three thunks stay in residual units because the function they jump to is not
matched yet, or because their string is pooled in another file. The reasons are
in `config/tu-profile-units.txt`.

## Translation units

| TU | Unit | Functions | Newly verified | Legacy units retired |
|---|---|---|---|---|
| AnalogStick.cpp | `tu-analog-stick` | 19 | 2 | 5 |
| AnimatorTree.cpp | `tu-animator-tree` | 44 | 8 | 10 |
| BehaviorManager.cpp | `tu-behavior-manager` | 15 | 4 | 4 |
| CStreamTextureManager.cpp | `tu-c-stream-texture-manager` | 11 | 2 | 5 |
| Helicopter.cpp | `tu-helicopter` | 34 | 0 | 16 |
| MenuManager.cpp | `tu-menu-manager` | 59 | 0 | 27 |
| MissionConditionBeQuick.cpp | `tu-mission-condition-be-quick` | 10 | 4 | 3 |
| MissionConditionProtectCar.cpp | `tu-mission-condition-protect-car` | 6 | 0 | 3 |
| SlideControl.cpp | `tu-slide-control` | 3 | 0 | 3 |
| SpyGauge.cpp | `tu-spy-gauge` | 11 | 0 | 3 |
| Teleport.cpp | `tu-teleport` | 10 | 1 | 4 |
| WorldDescriptor.cpp | `tu-world-descriptor` | 9 | 4 | 3 |

## Totals

`record` verified 5,796/8,045 game functions, 380,548/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 25 functions and 1,378 code
bytes more than batch 2.
