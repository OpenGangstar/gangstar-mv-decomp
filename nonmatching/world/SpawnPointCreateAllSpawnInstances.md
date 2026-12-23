# SpawnPoint::CreateAllSpawnInstances (nonmatching, released)

- Symbol: `_ZN10SpawnPoint23CreateAllSpawnInstancesEv`, retail 0x32d648,
  308 bytes, area world.
- Attempts: 5 of 6 (1 under got-tools-v3, 4 under got-tools-v3.2).
- Best: 312/308 bytes, diff_bytes=234, non_reloc_diff=200,
  first_non_reloc_diff=0xc (flags plus `-fno-data-sections`).
  Suggest fails first with `generic GOT: 0x32d672: not a Thumb BL/BLX`
  because the code differs. local_rodata/static_initializer were never
  reached, so the "retail span overlaps a named symbol" check is untested.

## Layout now matches retail
- The retail `.rodata` block (0x5be150..0x5be278) holds, in order:
  `gameloft::ai::civ_vehicle_trans` (9 ints), `cop_vehicle_trans` (33),
  `scripted_vehicle_trans` (18), then `_ZZ...E6C.1980` (the extras pairs)
  at +0xf0. Retail reaches C.1980 through a Thumb-1 section anchor at
  block+0x80 (`adds r1, #112`).
- The SpawnPoint.cpp `_GLOBAL__I_` (0x32d42c, 0x12c bytes) shows why the
  tables are emitted: the header defines
  - `glitch::ps::vHalf` (vector3d<float> 0.5, 0.5, 0.5) in .bss;
  - `gameloft::ai::civ_vehicle`, `cop_vehicle`, `scripted_vehicle`
    (8 bytes each: table pointer and count 9/33/18) with dynamic
    initialisers.
- With those header objects in the draft (see the .cpp), GCC emits the
  same .rodata order and anchors (.LANCHOR2 at 0x80, C at 0xf0) and the
  same .bss order (vHalf, civ, cop, scripted).
- Do not use `-fno-toplevel-reorder`. It fixes the order but disables
  section anchors, so the `adds #112` disappears.
- `__attribute__((used))` alone does not fix the order: C is emitted first.

## Remaining blockers
- Register allocation:
  - Retail spills the GOT base to sp+4 and `&counts` (sp+16) to sp+8, and
    reloads both in the loops. It keeps gom in r9.
  - The draft keeps `&counts` in r8, the GOT base at sp+8, and gom in fp.
  - Frame offsets already match: counts at sp+16, extras at sp+1040.
- The inner compare is fixed (`cmp r3, r1; blt`). It now loads the count
  through the inline accessor `SpawnMetatypeCount(type)` (misc-2 compare
  recipe).
- The full retail static initializer also does more:
  - zeroes the ten `SpawnPoint::s_*Center*` vectors;
  - constructs `SpawnPoint::s_spawnPoints`, `gSpawnZones` and
    `gSpawnPoints` (each 12 bytes, registered with `__aeabi_atexit`).
  - These are GLOBAL definitions of this TU. A matching
    `static_initializer` therefore needs those globals defined in the unit.
    got-tools-v3.2 only covers locals (as in the World::GetInstance
    example), so this probably needs a tool design.

## Update (r6-init)
The static initializer (0x32d42c, 300 bytes) is matched in `tu-spawn-point`, with the header tables and
the globals above. The layout no longer blocks this function; the register allocation still does.

## Listing against the saved form (r19-less, recompiled unchanged)

Besides the register allocation, the pool loop differs in shape. Retail steps the slot pointer with the
load for `deactivate` (`ldmia r4!, {r0}`), so the increment is in the body and the loop is entered at its top.
The draft steps the pointer at the top of the next iteration and enters the loop with a jump. Retail also keeps the
running offset on the stack (sp+0), not in sl. The loop shape should be corrected before the registers
are compared again. No form was found that predicts both, so the last attempt is unused.
