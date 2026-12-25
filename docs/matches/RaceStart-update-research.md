# RaceStart::update

Update 2026-12-25: matched. `RaceStart::update` (0x2fc79c, 304 bytes) is exact in `tu-script-commands`.
It took at least 9 attempts, 2 of them in the last round; the exact number of the early ones was never
recorded.

## What made the difference

Only the registers of `elapsed`, the sound manager and the menu were wrong. Retail has the sound manager in
r7, the menu in r8 and `elapsed` in sl, and the saved form had `elapsed` in r7. The order comes from the
allocation priority, which depends on the block frequencies. `elapsed` had to be used in a block with a lower
frequency.

The start condition is stored in a flag, and the flag is tested right after. GCC threads every incoming edge of
that test. The first predecessor in the PHI then keeps the original block with a reduced, stale frequency, and
the other target gets a duplicate with the summed frequency. The order of the if/else arms that set the flag
therefore decides which side gets the lower number:

```cpp
    const bool skipped = ScriptManager::getInstance()->areBlockingCommandsSkipped();
    bool started;
    if (!skipped && StoryManager::s_raceTimer > 0)
        started = false;
    else
        started = true;
    if (started) {
```

| Form in this round | Size | Differing bytes |
|---|---|---|
| saved form (`skipped || timer <= 0` in the condition), rebuilt unchanged, not counted | 300/304 | 98 |
| flag `started = skipped`, then `if (!started) started = timer <= 0` | 316/304 | 125 |
| if/else as above, running countdown first | 304/304 | 0 |

The text buffer is the function static `buffer`, the last 12 bytes of the unit's `.bss` block. The format
string `"%d"` is the end of a longer string at 0x5d9ed8 that other units use as well.

## Earlier attempts

Forms tried before: a local for the remaining time, and references instead of pointers for the two managers.
Neither gave the retail registers.

- `RaceStart::update` (0x2fc79c): apart from the .bss buffer position, only registers differ. Retail has sound r7, menu r8, elapsed
  sl; the saved form has elapsed r7, menu r8, sound sl. Elapsed costs 12,880 and sound and menu 11,576 each. Retail needs elapsed below
  them, which needs a timer block frequency below about 4,470 (now a stale 6,100, because `||` with a call goes through a
  temporary). Two test functions repeated this condition, one in the saved and one in the opposite polarity, and count as 2
  attempts on top of the earlier ones (at least 5, exact number not established). The opposite polarity moved the start block out of line, unlike retail.

## The .bss block (from ScriptCommandsStaticBuffers.md)

The table below described why this function and `ObjectSetNearestWaterEdgeDestination::setup` (0x2f307c) were
blocked on the `.bss` layout. The layout is reproduced in the unit since then, and both functions are matched.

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
