# PhysicAttributes::GetPathPos(int) — nonmatching (GOT row)

- Target: `_ZN16PhysicAttributes10GetPathPosEi`, Miami Thumb 0x2a4371, 316 bytes.
- Mode: `miami_got_generic_v1`. The function loads `PhysicAttributes::s_heightmapIndex` through GOT slot 0x67604c.
- Source: `PhysicAttributesGetPathPos.cpp`, adapted from WCH `PhysicAttributes.cpp:222`. In Miami, `indices` comes from `s_heightmapIndex[region]`, and the static `GetHeightmapPosition(int region, int index)` replaces the mesh-buffer `getPosition` calls plus the absolute-position add.
- Flags: Miami Thumb set plus `-fno-rtti`.

## Status

The `--measure` result is `obj_size=308` against `retail_size=316`, with `non_reloc_diff` ≈ 223. Control flow and calls match. Register allocation and induction-variable choice differ:

- Retail keeps the GOT base in r5, spills `region` to sp+4 (frame 0x24 against 0x1c), and moves sret to r8 so that r4 can hold the found flag.
- Retail walks `indices` with a scaled byte index (`ldrh r7,[fp,r5]`, where r5 advances by 2 each step). The compiled output walks a pointer.
- Retail branches `bgt` into the loop body (placed after the epilogue). The compiled output falls into the loop with `ble`.

## Attempts (pool round 2026-12-15, worker audio)

All attempts produce an identical 308-byte object:

1. The WCH structure as-is.
2. Early handling of `index >= pathLength - 1`.
3. `int`-typed offset and region locals.
4. A per-iteration `current = offset + i` local.

## Next hypothesis

Retail's spill and register pressure suggest one more live value across the loop. Candidates are a `nextIndices + nextOffset` pointer or an index-table pointer computed before the second path read, or `s_heightmapIndex[path[index].region]` read without a named `region` local.

### Later attempt (same round)

5. Member-wise copy constructor and assignment on `vector3d`. This gave 304 B, which is worse.

Retail detail for the next try:
- Retail keeps the sret pointer in r8, so r4 can hold the found flag.
- `indices[offset + i]` is hoisted per outer iteration, and the inner loop walks `nextIndices + nextOffset`.
- The `index < pathLength - 1` body is placed after the zero-return and pathTarget blocks (`bgt` to the body).
- The frame is 0x24: `region` spills to sp+4, `first` is at sp+20 and `second` at sp+8.
