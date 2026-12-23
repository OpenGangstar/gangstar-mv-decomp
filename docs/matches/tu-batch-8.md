# TU rollout batch 8

The eighth batch after [batch 7](tu-batch-7.md). It adds 10 functions to 7
existing translation units and verifies 48 static initializers. No unit, shared header or verification rule changes.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| ScriptCommands.cpp | `tu-script-commands` | 2602 | 3 |
| PhysicAttributes.cpp | `tu-physic-attributes` | 67 | 2 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 130 | 1 |
| MenuWidget.cpp | `tu-menu-widget` | 189 | 1 |
| Player.cpp | `tu-player` | 116 | 1 |
| SaveGame.cpp | `tu-save-game` | 30 | 1 |
| ScriptManager.cpp | `tu-script-manager` | 87 | 1 |

## Totals

`record` verified 7,416/8,045 game functions, 568,504/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 58 functions and
9,974 code bytes more than batch 7.
