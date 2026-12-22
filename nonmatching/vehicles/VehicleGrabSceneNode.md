# Vehicle::grabSceneNode (blocked by tooling)

| Field | Value |
|---|---|
| Symbol | `_ZN7Vehicle13grabSceneNodeEiPPPv` |
| Address | 0x34bcac |
| Size | 588 B |
| Source | `VehicleGrabSceneNode.cpp` |

## Status: code matches, the tool rejects the data section

The instruction stream matches: the standalone probe shows no differences other than literal pool and relocation fields. As unit `vehicle-grab-scene-node`, the `--measure` result was:

`obj_size=588 retail_size=588 non_reloc_diff=0`

It still can't be verified. The function copies a constant local array, `const VehicleLightDef defs[3]` (three light .bdae files, each with two dummy node UIDs), from compiler-local data. GCC emits that array as `.data.rel.ro.local._ZZN7Vehicle13grabSceneNodeEiPPPvE3C.5`, 48 B. It matches retail 0x63d328, which is reached via GOTOFF and holds string pointers, so the section needs relocations.

got-tools v3.2 `local_data_of` rejects every `.data.rel*` section:

`local_data requires address, size, kind (bss/data), objects (and data sha256)`

`local_rodata` cannot hold relocated data either. The function stays blocked until got_generic supports relocated compiler-local data, either as `.data.rel.ro.local` with its R_ARM_ABS32 entries checked against retail R_ARM_RELATIVE entries, or some equivalent. The unit was removed from config and objdiff.

## Needed for exact verification

- In this source, the pool id returned by `findOrCreatePool` must be kept in a local, not re-read from `light.pool`, before the two `grab` calls.
- Unit spec once supported: the stock flags and the symbol above. The suggested `local_data` entry was address 0x63d328, size 48, object `[0, 48, "_ZZN7Vehicle13grabSceneNodeEiPPPvE3C.5"]`, sha256 3e78df4a4278d276152d1376466e37ab49f70b32e1b2063bc73ca3905311f077. That hash covers the unrelocated bytes.

## Proposed annotations

| Location | Name |
|---|---|
| Vehicle +696 / +708 | siren pools |
| Vehicle +700 / +712 | siren nodes (hidden; first animator stopped) |
| Vehicle +704 | siren parent (info[12]) |
| Vehicle +716 | `VehicleLight lights[3]`, 36 B each (pool, two light nodes, two dummies) |
| Vehicle +1004 | `sceneNodeGrabbed` |
