# Vehicle::InitNPCEngineSounds blocked by a tool gap

- Symbol: `_ZN7Vehicle19InitNPCEngineSoundsEi`, retail 0x3466c4, 224 bytes.
- Source: `VehicleNPCEngineSounds.cpp`, a 14-case switch that sets the engine sound pair at +0xcc/+0xd0.
- `tryunit --measure`: obj_size 224 equals retail_size 224, non_reloc_diff 0. The 14 decoded jump-table targets agree with the source.
- Blocked: the switch jump table is a GOTOFF-referenced table in `.rodata` (retail 0x5c2494, 14 entries) with relocations. `miami_got_generic_v1` rejects it with
  "generic GOT: relocation outside selected code or not canonical REL".
- It needs tool support for a function-local jump table in rodata.
