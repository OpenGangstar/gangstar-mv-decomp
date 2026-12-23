# TU rollout batch 11

The eleventh batch after [batch 10](tu-batch-10.md). It adds 24 functions to 12
existing translation units and verifies 21 static initializers. 15 of those initializers are the
only game function of their file, so each gets a small unit of its own.

## Verification rules

Tools v3.7.14 and v3.7.15 are described in [BUILDING.md](../BUILDING.md). An independent review
found no way for them to credit code that differs from retail. In short:

- An engine function that retail kept from a game file's own object can be declared in
  `library_comdats`. It is compared with retail and never credited.
- A shared `.rodata` section may contain named objects, each checked by offset, size and name.
- A unit may consist of a static initializer alone.
- An initializer may call a local extra whose bytes were verified.
- Strings in other files' named tables no longer count as candidates for the linker's string sharing.

Because these rules touch the generic verifier, all 228 units were compiled, linked and compared
with retail again.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| Metro.cpp | `tu-metro` | 30 | 5 |
| CollisionHelpers.cpp | `tu-collision-helpers` | 10 | 3 |
| MenuState.cpp | `tu-menu-state` | 229 | 3 |
| PhysicAttributes.cpp | `tu-physic-attributes` | 70 | 3 |
| Application.cpp | `tu-application` | 104 | 2 |
| Moto.cpp | `tu-moto` | 37 | 2 |
| CustomSceneNodeAnimator.cpp | `tu-custom-scene-node-animator` | 43 | 1 |
| EnvZone.cpp | `tu-env-zone` | 26 | 1 |
| MenuWidget.cpp | `tu-menu-widget` | 190 | 1 |
| Teleport.cpp | `tu-teleport` | 14 | 1 |
| WantedLevelManager.cpp | `tu-wanted-level-manager` | 18 | 1 |
| WeaponManager.cpp | `tu-weapon-manager` | 37 | 1 |

## Totals

`record` verified 7,509/8,045 game functions, 605,144/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 45 functions and
12,336 code bytes more than batch 10.
