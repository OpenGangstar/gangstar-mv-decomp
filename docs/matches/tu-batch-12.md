# TU rollout batch 12

The twelfth batch after [batch 11](tu-batch-11.md). It adds 10 functions to 5
existing translation units and verifies 13 static initializers. No unit, shared header or
verification rule changes.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| Character.cpp | `tu-character` | 253 | 4 |
| Player.cpp | `tu-player` | 125 | 3 |
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 19 | 1 |
| PhysicAttributes.cpp | `tu-physic-attributes` | 71 | 1 |
| ScriptCommands.cpp | `tu-script-commands` | 2605 | 1 |

## Totals

`record` verified 7,532/8,045 game functions, 611,156/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 23 functions and
6,012 code bytes more than batch 11.
