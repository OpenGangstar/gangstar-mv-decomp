# TU rollout batch 14

The fourteenth batch after [batch 13](tu-batch-13.md). It adds 13 functions to 5
existing translation units.

## Verification rules

Tools v3.7.16 is described in [BUILDING.md](../BUILDING.md). An independent review found no way for
the new rules to credit code that differs from retail. In short:

- A shared code section may contain GCC's local `.LTHUNKn` alias of a declared member.
- Library COMDATs that share a section can be declared together. Each is compared with retail and
  never credited. The first function of an object can be proven from retail's symbol table.
- A unit can declare the WEAK `.bss` static of a function that it defines. No unit uses this yet.

Because these rules touch the generic verifier, all 228 units were compiled, linked and compared
with retail again.

The review also found that two exact functions, the checked placement new of thread.cpp and
`Destruct<vox::StreamInterface>`, are engine code. They are not selected; see
[PlacementNewChecked.md](../../nonmatching/libraries/PlacementNewChecked.md).

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 27 | 8 |
| VirtualButton.cpp | `tu-virtual-button` | 12 | 2 |
| Helicopter.cpp | `tu-helicopter` | 38 | 1 |
| TouchScreenBase.cpp | `tu-touch-screen-base` | 39 | 1 |
| WeaponManager.cpp | `tu-weapon-manager` | 38 | 1 |

## Totals

`record` verified 7,562/8,045 game functions, 615,716/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 13 functions and
704 code bytes more than batch 13.
