# MenuState::GotFocus research

Inactive source for `_ZN9MenuState8GotFocusEv` (0x35a50d, 268 bytes). No credit.
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Externals: MenuManager::getInstance, areAnimsEnabled, MenuWidget::IsVisible.
Miami iterates 35 widgets (WCH 32); widget table at manager+488/492, widget
ids at this+92/96, IsModal at vtable +64.

## Attempts (4)

1. WCH form with `included` flag: 129/129 instructions, size differs.
2. gameswf-style id array struct: identical output.
3. `entry < count` after the search loop: identical output.
4. -fno-ivopts (precedent in menufx-get-state): worse (137 instrs).

## Remaining difference

Inner search loop: retail indexes `elements[entry]` (lsls/ldr) and compares
`index == elem`; ours strength-reduces to an ldmia pointer walk. Register
roles of this/manager are swapped (retail: this r7, manager r8 with
`add r2, sl` address forms).

## Next hypothesis

An inline helper or different element type that prevents the ivopts
pointer walk while keeping the outer exit test as `cmp r4,#35; bne`.
