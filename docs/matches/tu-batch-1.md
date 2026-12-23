# TU rollout batch 1

The first batch of the translation-unit rollout, after the
[Vehicle.cpp pilot](tu-vehicle-pilot.md). Each retail translation unit gets one
`miami_tu_v1` unit and one source file, built with got-tools v3.7.5 and checked
by the TU rules.

## Translation units

| TU | Unit | Functions | Absorbed legacy units |
|---|---|---|---|
| AnimationManager.cpp | `tu-animation-manager` | 29 | 12 (animation-manager-*, animation-descriptor-read, data-animation-set-read) |
| Boat.cpp | `tu-boat` | 56 | 15 (boat-*, vehicles-boat-handle-destruction, vehicle-left-eject-animation, vehicle-queries, vehicle-trivial-accessors) |

Boat.cpp also verifies one new function: the `_ZThn44_` Vehicle getMarkerType
thunk (20 bytes).

## ScriptCommands.cpp closure checkpoints

51 more ScriptCommands vtable-closure slots are matched in legacy units
(2,566 bytes), in three commits of 20, 10 and 21 slots. A ScriptCommands.cpp TU
merge is still open: it mixes generic-GOT and default units and needs `.bss`
anchor statics, which is planned for a later got-tools release. The
`ActorDie::setup` near miss is preserved under `nonmatching/scripting/`.

## Totals

`record` verified 5,286/8,045 game functions, 338,382/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 52 functions and 2,586 code
bytes more than main.
