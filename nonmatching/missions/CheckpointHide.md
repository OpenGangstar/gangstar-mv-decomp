# Checkpoint::hide (0x31dbdc, 76 bytes) - nonmatching

Source: `CheckpointHide.cpp`, compiled in unit `tu-checkpoint`. The size is 76 against 76 and every
instruction is present. One instruction is scheduled differently: retail loads the node pointer
(`ldr r0, [r4, #32]`) after `movs r2, #2`, ours loads it before.

Six attempts, all with this difference: four source forms of the flag clear (the last one an
inline `clearFlags(int)` helper), a one-bit bitfield (which also changes the access to `ldrb` and
`strb`), and the plain form compiled without `-fno-strict-aliasing`.
