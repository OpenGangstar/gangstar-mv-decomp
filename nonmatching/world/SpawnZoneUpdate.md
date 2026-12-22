# SpawnZone::Update (nonmatching)

- Symbol: `_ZN9SpawnZone6UpdateEi`, retail 0x32f200, 212 bytes, area world.
- Mode: miami_got_generic_v1 (GOT `g_printSpawnInfo`, `s_metatypesSpawnCst`).
- Control flow, layout and calls are reconstructed in SpawnZoneUpdate.cpp.
  - Visible points vector at +76; delay short at +36; zone type at +40;
    metatype byte at +44.
  - Without a free slot, only occupants of type 204 or 205 are retried.
- Best result: 208 vs 212 bytes (empty first base, so there is no upcast
  null check); diff 151, first_non_reloc_diff=0x8. A polymorphic first base
  at +4 gives 224 bytes, with a branchless `p ? p+4 : 0` select.
- Open problems:
  1. Retail reads the occupant type through a branchy null check:
     `p ? ldrb [p+44] : ldrb [44]` (the constant 44 is kept in sl). This
     looks like a zero-offset base conversion that GCC did not fold. The
     source form is unknown.
  2. Registers: retail keeps this in r4, the GOT base in r6, hasFreeSlot in
     r8 and 44 in sl. It saves {r3-r7, r8, sl}; the compiled code also saves r9.
- Splitting the 204/205 tests into separate ifs keeps the two compares, as
  in retail (otherwise they fold into a range check).
