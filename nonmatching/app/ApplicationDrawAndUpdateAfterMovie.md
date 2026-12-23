# Application::_Draw (0x28d5f8, 1584 bytes) and Application::UpdateAfterMovie (0x28dc28, 736 bytes)

`ApplicationDrawAndUpdateAfterMovie.patch` applies to `src/game/app/Application.cpp` and
`config/android-arm.json` at c8c4787a (`git apply`). It adds both functions to
`tu-application` with the flags `-fstack-protector` and `-finline-limit=72`. Object-level
result (`tryunit --measure`); the 101 functions already selected in the unit keep
`non_reloc_diff=0`. Nothing was linked and no credit is claimed.

## UpdateAfterMovie: 736/736, one form tried

Every instruction agrees except ten loads and stores whose immediate is the offset of a
static in the unit's `.bss`: ours are 0x24 (36) bytes lower than retail's. The source is
finished; only the layout below is missing.

## What blocks both functions: the unit's data layout

- Retail `.bss` from 0x681350: the two `_Update` timers and their guards (16 bytes), then
  `glitch::ps::vHalf` (12), `gameloft::ai::civ_vehicle`, `cop_vehicle` and
  `scripted_vehicle` (8 each), then `_Draw`'s `colors` guard (+0x34) and `colors` (+0x38),
  then `s_frameUpdateStart` (+0x48), `s_frameTotalUpdateTime`, `s_frameUpdateCount` and
  `s_frameUpdateTime`. The four objects in between belong to header statics that only the
  file's static initializer (`_GLOBAL__I_`, 0x285b74) writes.
- Retail `.rodata`: `_Draw` reads `g_viewportConfig` (0x5b754c) as an anchor at 0x5b7504
  plus 0x48. That anchor lies 0x100 bytes into the unit's section, after
  `fast_atof_table`, the `operator[]` name and the `*_vehicle_trans` tables.
  `ApplicationUpdateKeys.md` describes the first two.

So the static initializer's data and the rule needed by UpdateKeys have to be in the unit
before either function can be selected.

## _Draw: 1556/1584, five of six attempts used

Besides the offsets above, one real difference is left: the inlined
`gCollisionSegmentHandles.size()`. Retail loads `start.node` before `finish.current` and
keeps the latter in r5; the build does the opposite. The earlier position of two
`adds r3, r5, #0` argument moves probably follows from that use of r5.
`nonmatching/rendering/GS3DStuffIsAllStreamingDone.md` has the same open problem.

Settled points:
- The body is written twice, once for `GSInterruptLoading::IsLoading` and once for the
  normal case. A single body with later tests was not tried.
- The viewport rectangle is a temporary passed to an inline driver method. As a named local
  the two copies share a stack slot, and passed directly to the virtual call the vtable is
  loaded too early.
- `gDrawTime` adds an `int` holding the elapsed time; without it GCC reassociates the sum.

Forms tried:
1. Named rectangles, unsigned time sum: 1540 bytes.
2. Rectangle temporaries passed straight to the virtual call: 1572 bytes.
3. Inline `setViewport`, copied deque iterators: 1540 bytes.
4. As 3 with STLport's `subtract` and a `bufferSize()` function, plus the two flags: 1556
   bytes. The `.bss` starts with the `_Update` timers, as in retail (the patch).
5. As 4 with the buffer size as an enumerator: 1540 bytes. `size()` is closer in length
   (`subs #4`, `lsls #3` as in retail), but GCC puts `colors` first in `.bss`, which breaks
   `_Update`.
