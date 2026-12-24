# CollisionHelpers::canGoToPoint(Capsule2D, Capsule2D, float&, b2Vec2&) (nonmatching)

- Symbol: `_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2`, retail 0x29d07c,
  888 bytes, unit tu-collision-helpers.
- Source: `CollisionHelpersCanGoToPointCapsule.cpp`, the whole translation unit with the function
  at the end. Every other selection of the unit measured non_reloc_diff=0 with it.
- Status: 6 of 6 attempts used. Best result: 888/888 bytes, and only two instructions differ. At
  +0x244 retail loads `[sp,#0x1c]` (path start y) into r3 and then `[sp,#0x18]` (x) into r0; ours
  loads the same registers in the opposite order. Relocations were not checked by a link.

## Attempts

| Form | Result |
| --- | --- |
| 1. Index loops, temporary `Capsule2D`, `start(start), end(end)`; `if (!(a < b))` | 904 bytes |
| 2. `Capsule2D` derived from `Segment2D` | 920 bytes: the dead Segment2D vtable store stays |
| 3. Stand-alone class, `start(x, y), end(x, y)`; a named `distance` local in the last two loops | 888, only the first loop differs |
| 4. First loop over a `Detour*` | 888, compare operands swapped as well |
| 5. Index loop, `start(start), end(end)`, and a named `const Capsule2D detourPath` | 888, only the order of three moves at +0x236 differs |
| 6. Form 5 with `end.x` and `end.y` assigned one by one in the constructor body (this file) | 888, only the two loads at +0x244 differ |

## What the dumps show

- The path capsule must be a named local. GCC does not give the slot of a temporary the frame base
  it uses for spill slots, so sched2 treats the spill reloads as dependent on its stores and does
  not hoist them.
- A named `distance` local keeps `nearest` in one register in the last two loops.
- Copying `end` as a struct gives the right loop body, but ivopts then starts the first loop from
  `&detours[0].position`. Retail starts it as a copy of `&detours`, after the end pointer.
- Copying `end` by element gives the right induction variable. The load of `position.x` then
  depends only on the store of `start.x`, which raises the priority of the x reload.

## Next hypothesis

Keep `start(start), end(end)` and the named local, and make the struct access of the first loop
start at the element itself, for example through `Detour& detour = detours[i]`.

Free recheck 2026-12-25 (not counted): `CollisionHelpersCanGoToPointCapsule.cpp` in today's `tu-collision-helpers`: 888/888 bytes, 4 differing bytes.
