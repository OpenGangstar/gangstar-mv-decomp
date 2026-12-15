# RenderFX::GotoFrame(gameswf::character*, int, bool): near match

Retail `_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib`, Thumb `0x3b0a0d`,
60 bytes. Zero credit.

Source: `RenderFXGotoFrame.cpp` (adapted from WCH menufx.cpp:881-887).
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing`.

Miami vtable slots verified from retail: `is` +8 (type 2 = sprite),
`gotoFrame` +332, `setPlayState` +148 (argument `!play`).

## Remaining difference

Size and every instruction match except the argument setup order before the
`gotoFrame` call (+0x22):

    retail:   adds r1, r6, #0 ; adds r0, r4, #0 ; blx r3
    compiled: adds r0, r4, #0 ; adds r1, r6, #0 ; blx r3

## Attempts (3, same bytes each time)

1. WCH function-pointer vtable view (`characterMethods(c).gotoFrame(c, frame)`).
2. Real C++ virtual-call view (84-slot class, `sprite->gotoFrame(frame)`).
3. gameswf `cast_to<sprite_instance>` shaped inline helper, then null test.

Next hypothesis: the retail argument order may come from a different
gotoFrame signature (e.g. a wrapper taking the frame first, or a by-value
temporary) rather than from the guard shape.
