# Checkpoint::hide (0x31dbdc, 76 bytes) - nonmatching

Source: `CheckpointHide.cpp`, compiled in unit `tu-checkpoint`. The size is 76 against 76 and every
instruction is present. One instruction is scheduled differently: retail loads the node pointer
(`ldr r0, [r4, #32]`) after `movs r2, #2`, ours loads it before.

Six attempts, all with this difference: four source forms of the flag clear (the last one an
inline `clearFlags(int)` helper), a one-bit bitfield (which also changes the access to `ldrb` and
`strb`), and the plain form compiled without `-fno-strict-aliasing`.

## Round 21 (worker r21-d11)

No proposal. After the `ldrh`, `movs r2, #2` and `ldr r0, [r4, #32]` have the same priority (46). The scheduler prefers the
one with more dependents: the load has 5 and the move 4. The extra one is the epilogue, because the load reads r4.
Retail needs the move to win, so its instruction must have another dependent or a longer chain there. The
exact sister `show` has the same tie and issues the load first, as retail does. No source form was found.
Attempts so far: 6.

Free recheck 2026-12-25 (not counted): `nonmatching/missions/CheckpointHide.cpp` in today's `tu-checkpoint`: 76/76, 4 differing bytes.
