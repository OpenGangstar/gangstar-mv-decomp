# Application registration list removal (nonmatching)

Targets (Miami retail Thumb, each 56 bytes):
- `_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE` 0x2854b5 (list +0x179b4)
- `_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable` 0x2854ed (list +0x179ac)
- `_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable` 0x285525 (list +0x179a4)
- `_ZN11Application19UnRegisterForUpdateEP10IUpdatable` 0x28555d (list +0x1799c)
- `_ZN11Application17RegisterForUpdateEP10IUpdatable` 0x2855c1 (list +0x1799c)

The push_back-only members RegisterForIrrlichtEvents and
RegisterForDrawingInScene match exactly in src/game/app/ApplicationRegistration.cpp.

Source: `ApplicationRegistration.cpp` (attempt-2 form). Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.
External bindings: `_Z11CustomAllocj` 0x2816a9 (32 bytes),
`_Z10CustomFreePvi` 0x2813b9 (96 bytes); get hashes with symhash.py.

## Result

Same size and instruction sequence; only the operand order of the
sentinel/node compare differs:
- remove(): retail `cmp r6, r3` (sentinel, node) at loop entry and in the loop;
  candidate `cmp r3, r6`. First differing byte +0xe.
- RegisterForUpdate walk loop: retail `cmp r3, r4` in the loop body, candidate
  `cmp r4, r3` (entry compare already matches).

## Attempts

1. `while (first != &root)` - compare order reversed.
2. `while (&root != first)` - identical bytes to 1 (GCC canonicalizes).
3. `last = &root` computed before `first` - size changed (worse).

## Next hypothesis

Operand order follows pseudo numbering. Use STLport's own `list::remove`
shape (iterator objects, `_M_node` members, `erase` via `_List_base`) and the
STLport `push_back`/`insert(end())` path for RegisterForUpdate. The
RegisterForUpdate walk is likely an inlined size()/end-search residue.
