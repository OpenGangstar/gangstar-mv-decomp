# Message::update, nested WCH form (nonmatching, continued from ui-1)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN7Message6updateEd` | 0x2bb589 | 362 | [MessageUpdateNested.cpp](MessageUpdateNested.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. The coordinator transferred this function from ui-1 to ui-2; ui-1's
three attempts are recorded in ui-1's nonmatching/ui/MessageUpdate.md.

Attempt 4 (ui-2) uses ui-1's Miami field layout with the exact nested if/else structure
of WCH Message.cpp:138. That structure has no early returns. The PLT externals come from
hud_plt.json: __aeabi_i2d, __aeabi_dsub, __aeabi_d2iz and __aeabi_d2f.

After removing operands, the instruction-level diff against retail shows:
- **Same instructions.** Ignoring `bl` versus `blx` for the PLT calls, the content is
  identical.
- **Two layout differences, both about which path is treated as rare.**
  1. `timer <= 0`. Retail uses `ble` to an out-of-line `setAnim(defaultAnimation);
     timedDisplay = false` block. This build uses `bgt` to the return block, then `b` to
     the setAnim block.
  2. `IsAnimOver(...) || animationId == -2` and `... || animationId == -3`. Retail
     branches `beq` to out-of-line blocks for the `animationId` tests. This build tests
     `animationId` inline.

Budget: 4 of 6 used (3 by ui-1, 1 by ui-2).

Ideas left for the remaining 2 attempts:
- A Message.h inline helper that wraps the `IsAnimOver || id == N` tests, so they inline
  late.
- A `timer` update helper that returns bool.
