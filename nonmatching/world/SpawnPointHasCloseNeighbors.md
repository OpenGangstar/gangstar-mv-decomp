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
