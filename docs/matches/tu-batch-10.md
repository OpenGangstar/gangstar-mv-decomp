# TU rollout batch 10

The tenth batch after [batch 9](tu-batch-9.md). It adds 16 functions to 7
existing translation units and verifies 3 static initializers. No unit, shared header or
verification rule changes.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| Player.cpp | `tu-player` | 121 | 5 |
| Character.cpp | `tu-character` | 248 | 4 |
| ScriptCommands.cpp | `tu-script-commands` | 2604 | 2 |
| menufx.cpp | `tu-menufx` | 113 | 2 |
| ASprite.cpp | `tu-asprite` | 43 | 1 |
| AnimatorTree.cpp | `tu-animator-tree` | 49 | 1 |
| Vehicle.cpp | `tu-vehicle` | 170 | 1 |

## Totals

`record` verified 7,464/8,045 game functions, 592,808/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 19 functions and
3,954 code bytes more than batch 9.
