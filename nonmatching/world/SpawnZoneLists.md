# SpawnZone::GetAllSpawnZones / GetVisibleSpawnZones (nonmatching)

- Symbols:
  - `_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE`,
    0x32e9bc, 80 bytes;
  - `_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE`,
    0x32ec64, 92 bytes.
- Area: world.
- Mode: miami_got_generic_v1 (got-tools-v3.1).
  - GOT: `gSpawnZones`.
  - Callees: `SpawnZone::IsVisible` and the IPA clone
    `_ZNSt6vectorIP9SpawnZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6`
    (vector*, position, value&), declared with an asm label.
- Best result: 68 vs 80 and 80 vs 92 bytes (3 attempts).
- Instructions and calls match. The only difference is block duplication:
  - retail gives each push_back path (in-capacity store, overflow call) its
    own copy of the loop latch (GOT reload, `it += 4`, compare), 6
    instructions each;
  - GCC 4.4 here shares one latch, so each function is 12 bytes shorter.
- Also tried, with no change in size:
  - swapping the push_back branches;
  - `__builtin_expect` on the overflow test.
- Update (2026-12-23): both functions match, byte for byte in the object, when GCC
  itself clones the vector's growth path instead of calling a separate function: use the
  explicit specialisation in SpawnZoneInsertOverflow.cpp inside tu-spawn-point with
  `-finline-limit=72` and write both functions as in SpawnZoneLists.cpp. They cannot be
  selected yet, because that clone's own bytes differ from retail in one register pair and
  an unverified local extra may not import CustomAlloc.
