# SpawnPoint::hasCloseNeighbors (nonmatching)

- Symbol: `_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject`, retail 0x32ccb4,
  236 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN17GameObjectManager5s_gomE`, `_ZN11LevelObject6s_typeE`.
  - PLT: `__aeabi_fsub`, `__aeabi_fmul`, `__aeabi_fadd`, `__aeabi_fcmplt`.
- Best result: size 236/236, diff_bytes=165, non_reloc_diff=124.
- Semantics (retail quirk): the ignored driver is read from the first listed
  object (`GetFirst(0)` result + 640), not from the vehicle argument.
- Open problems:
  1. Retail keeps the `position.Z = 0` store into the getPosition sret buffer
     (sp+12), after loading this->y and this->x. The compiled code removes it
     as a dead store, so the field loads are scheduled differently.
  2. Registers: retail keeps this in r8 and the constant 1 in r7; the compiled
     code swaps them.
- Separate `if (it == ignored) continue; if (it == object) continue;` gives
  the retail compare order and stack slots.

## Update in the merged SpawnPoint.cpp unit

The source is now written against the class views of src/game/world/SpawnPoint.cpp.
Best measured diff: 236 code bytes against 232, 10 normalized lines, one block move.

- `vector3d` with a user copy constructor keeps the `position.Z = 0` store, which solves
  open problem 1. Copying the spawn position before the two Z stores gives the load order.
- `hasFlag`, returning `(flags & flag) == flag`, solves open problem 2: retail's registers
  come out exactly.
- What is left: with `hasFlag`, GCC puts the loop step before the loop header and the
  `return true` block in line. Retail keeps the step at the end and `return true` out of
  line, which is what `!(flags & 1)` produces, but that form swaps the registers again.
- Moving the distance test into an inline bool helper gives the same bytes.

Next hypothesis: a form of the flag, type or pointer tests whose predicted probability lies
between those of the two flag tests.

## Attempt count: 6 (limit 6)

Two forms by worker world (combined and separate tests) and four by r4-world (copy constructor,
position order, hasFlag, inline helper). The untried idea in SpawnZoneHasCloseNeighbors.md
applies here too.
