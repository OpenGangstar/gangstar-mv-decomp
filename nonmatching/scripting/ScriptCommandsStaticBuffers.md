# RaceStart::update (0x2fc79c) and ObjectSetNearestWaterEdgeDestination::setup (0x2f307c): blocked on .bss layout

Source: `ScriptCommandsStaticBuffers.cpp` (unit `script-commands-static-buffers`,
GOT generic, flags + `-fno-data-sections`, removed from config).

Retail lays out the translation unit's section-anchored `.bss` block at GOTOFF
0x431e90 like this:

| Offset | Size | Symbol |
|---|---|---|
| +0x00 | 12 | `glitch::ps::vHalf` (header static) |
| +0x0c | 8 | `gameloft::ai::civ_vehicle` |
| +0x14 | 8 | `gameloft::ai::cop_vehicle` |
| +0x1c | 8 | `gameloft::ai::scripted_vehicle` |
| +0x24 | 4 | guard for `materials` |
| +0x28 | 20 | `materials` |
| +0x3c | 12 | `buffer` |

The global `SystemWaitForStreaming::s_elapsed` follows at +0x48. Both
functions reach the statics through the block anchor (+36, +40, +60).

The source reproduces the header statics as zero-initialised `static`
arrays marked `__attribute__((used))`, with the same names and sizes. RaceStart
comes first in the file, so GCC emits WaterEdge first. With that order GCC
puts guard, materials and buffer in retail order, but it always emits the
used header statics after them (+0x24 onward) rather than in front. With
`-fno-toplevel-reorder` the order is right (header statics, guard, materials,
buffer), but section anchors are switched off, so every static gets its own
GOTOFF literal and the code no longer matches. This is the case RECIPE.md
marks as unsupported (header statics before the function statics).

Other differences (measure with the plain anchored layout):
- WaterEdge: 400 B = retail. Apart from the anchor offsets the body
  looks identical, but it was not verified with the retail layout.
- RaceStart: 300 B against retail 304. Register allocation differs: retail
  keeps `elapsed` in sl, the sound manager in r7 and the menu in r8. GCC
  picks r7, r8 and sl.
