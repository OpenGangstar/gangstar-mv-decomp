# PhysicAttributes::UpdateEdgesCollisions(int): nonmatching (GOT row)

- Target: `_ZN16PhysicAttributes21UpdateEdgesCollisionsEi`, Miami Thumb 0x2ad245, 636 bytes.
- Mode: `miami_got_generic_v1`. GOT globals are `s_world`, `s_heightmapIndex` and `s_neighbors`.
- Source: `PhysicAttributesUpdateEdgesCollisions.cpp`, adapted from WCH `PhysicAttributes.cpp:498`.
- Flags: Miami Thumb set plus `-fno-rtti`.

The semantics are decoded completely:
- Body teardown goes through Box2DUserInfo's dtor and its `Free` operator delete.
- Three own vertices are added.
- Packed neighbours are 13-bit triangle numbers plus a 3-bit region.
- A direct neighbour vertex is added, followed by a triangle-fan walk around each edge vertex.

## Status

The `--measure` result is `obj_size=660` against `retail_size=636`, with `non_reloc_diff` ≈ 500. Remaining differences:

1. The fan-walk index `j` wraps branchlessly in the compiled output (`lsrs/adcs/rsbs/ands`, which is `j = j <= 2 ? j : 0`). Retail uses `cmp r4,#2; ble body; b reset`, where `reset: movs r4,#0`.
2. Compiled code tests the region before the triangle in the "same as previous triangle" check. Retail compares the triangle first.
3. Stack-slot and register assignment differ: retail keeps the GOT base at sp+4 and the 0x1fff mask in fp.

## Attempts (pool round 2026-12-15, worker audio)

1. Initial WCH-shaped walk with `if (++j > 2) j = 0`.
2. Interleaved `vertices[]` stores, with packed values typed `unsigned int`. This gives `lsrs` as in retail.
3. A `for (;;) { for (j = 0; j < 3; ++j) ... }` walk, with `j = 0; break;` after a step. Still if-converted.

## Next hypothesis

Something must stop ifcvt from merging the outer reset into the inner exit. Candidates:
- An outer-loop statement that only looks trivial.
- Different types for the triangle and region pair, such as an unpacking inline returning a struct, which might also fix the comparison order.
