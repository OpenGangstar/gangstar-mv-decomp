# GS3DStuff::setPerformanceType (0x290bb4, 276 B), nonmatching

Source: `GS3DStuffSetPerformanceType.cpp`. It needs `-fstack-protector`
(GOT unit). The harness was not run.

Local opcode diff: 110 against 110 instructions, 72 lines. The block
layout and the instruction shapes match retail; only register allocation
differs:

| Value | Retail | Ours |
| --- | --- | --- |
| ResStream address | spilled to sp+8 | r9 |
| Configuration count | fp | spilled to sp+8 |
| GOT base | r9 | sl |
| Configuration index | sl | fp |

Retail also forms the buffer address with `mov r3, sp; adds r3, #36`
instead of `add r3, sp, #36`.

Variants tried:
- a match flag with a single delete: 57 lines, but one instruction more;
- a Stream& alias for the buffer: 73 lines.
