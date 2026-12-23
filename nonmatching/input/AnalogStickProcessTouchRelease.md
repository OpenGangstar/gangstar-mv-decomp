# AnalogStick::processTouchRelease (Miami 0x2b8674, 192 B): nonmatching

Retail symbol `_ZN11AnalogStick19processTouchReleaseEv`, thumb, 192 bytes, with
its ARM thunk `_ZThn8_N11AnalogStick19processTouchReleaseEv` (0x2b8660). It is the
only function that emits the WEAK destructors of EvStickReleased,
EvLeftRightStickReleased and EvUpDownStickReleased (D1 0x2b8388/0x2b83b8/0x2b83e8,
D0 0x2b8490/0x2b8450/0x2b8470). Those six are selected in `tu-analog-stick` since r19 (2026-12-24)
without it: `__attribute__((used))` emits them, and their vtables are the declared COMDAT referrers.
The thunk still waits, because the function has no form of the retail size (200, 204 and 212 bytes).

Best attempt: `AnalogStickProcessTouchRelease.cpp` here, as a GOT unit
(`miami_got_generic_v1`, the standard GOT flags). The thunk and all six event
destructors measured `non_reloc_diff=0`. The function comes out at 200 B instead of 192 B.

The instructions match retail: the three event raises, the mode dispatch (case 0 is
LeftRight id 10, case 1 is UpDown id 12, the default is Stick id 8), the stack
slots (sp+0/+16/+32) and the registers r4-r6. Only the block layout differs. Retail falls through to the shared
epilogue (clear +108/+112, then `if (visible) { flags &= ~2; +64 = 0; +84 = 255; }`)
when `flags & 2` is clear, and every raise block reloads flags and branches back
to it. GCC 4.4 instead falls through into the raise path and duplicates the
epilogue head in one raise block.

Attempts (6/6):
1. if/else-if chain, inline epilogue: 200 B, epilogue duplicated.
2. Attempt 1 plus `__builtin_expect(flags & 2, 0)`: retail layout, but IRA then treats the raise
   blocks as cold. It saves only r4/r5, routes the bool through ip, and the function grows to 204 B.
3. switch with `default:` first plus expect: same as 2.
4. Epilogue moved into an inline HudElement helper (`endTouch`): same as 1 (the kept file).
5. HudElement flags as bitfields: same as 1.
6. switch with `default:` last, no expect: 212 B.

Next idea: find the real inline epilogue. It probably shares a helper with
`VirtualButton`, `SlideControl` or `WeaponSelector::processTouchRelease`,
which store the same +64/+84 pattern. Compare their retail block layouts.

Idea from processTouch (r11-input, not compiled, the limit is reached): there
the final `if (flags & 1)` stands outside the guarded block, so a hidden stick
reaches it too and GCC threads that path to the return. The false edge of the
guard then has no early return prediction, which changes the frequencies of
the whole function. Written that way here, the function would be
`if (flags & 1) { ...events, clears... }` followed by the visible test.
