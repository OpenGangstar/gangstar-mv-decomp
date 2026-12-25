# DebugConsole.cpp static initializer (0x3727c8) research

## Update 2026-12-25: matched

Unit `tu-debug-console`, 196 bytes, exact (round 33, r33-w4, attempt 3, 1 attempt in this visit).

Both points of the notes below are gone:

- `DP_Default::onKeyboardInput` is in the unit now and is the first user of `screenshotMode`, so `.bss` starts with that byte
  and `vHalf` follows at +4, as in retail.
- The verifier accepts a call from an initializer to a `verified` local extra since got-tools v3.7.15. `tu-behavior` already uses
  that for its own copy of the clone. No tool was changed. The empty clone at 0x3727c4 (2 bytes) is a verified local extra and
  gets no credit. GCC numbers it 2 here and 3 in retail.

The source uses STLport's string base with a natural `_M_allocate_block` template, as `Behavior.cpp` does. `DebugString`, the
provisional struct of the earlier source, is now that string.

Changed flags of the unit, with the evidence:

- `-fno-data-sections` in place of `-fdata-sections`: the statics and the globals of the file are one `.bss` block from 0xaab024,
  reached through one section anchor.
- `-finline-limit=72`: retail's initializer calls the specialised copy of `_M_allocate_block`. With the default limit GCC inlines
  the template and the call disappears. `tu-behavior` and `tu-memory` have the same flag. The other 23 functions of the unit stay exact.

`DebugConsoleInitializer.cpp`, which the notes below mention, has been removed. It is in the Git history.

## Earlier notes

Unit `tu-debug-console`. Near match, not selected. `DebugConsoleInitializer.cpp` is the whole
`src/game/core/DebugConsole.cpp` with the header statics and the globals of the file defined. Build it
with the flags of the unit, with `-fno-data-sections` in place of `-fdata-sections`.

| Attempt | Form | Result |
| --- | --- | --- |
| 1 | simplified STLport string with a natural `_M_allocate_block` template | 168 bytes, two calls inlined away |
| 2 | global empty stand-in for the allocation (the source here) | 196 bytes |

In attempt 2 the instructions, registers and literals are those of retail. The only differences are
the offsets of the ten stores to `glitch::ps::vHalf` and the `gameloft::ai` tables: each is 4 lower
than in retail.

Two things block it:

1. The order of `.bss`. Retail starts the block with `screenshotMode` (1 byte), and `vHalf` follows
   at +4. GCC gives a static its place in the block when a function first uses it, and the only
   function that uses `screenshotMode` is `DP_Default::onKeyboardInput` (0x371770). It is matched since
   2026-12-25 (r31-w8), so the present `DebugConsole.cpp` should give this order; the merged file was not compiled.
2. The initializer calls the empty clone of `_M_allocate_block` at 0x3727c4. The tools refuse such a
   call; see `nonmatching/ai/BehaviorInitializer.md`, which also has the natural form of the string.

Status 2026-12-25 (r31-w8): point 1 should be gone, point 2 still blocks the selection. `DebugConsoleInitializer.cpp` is older than the matches of
`DP_Default::onKeyboardInput` and `DP_Bike::onKeyboardInput`; merge it with the present source before the next build.
