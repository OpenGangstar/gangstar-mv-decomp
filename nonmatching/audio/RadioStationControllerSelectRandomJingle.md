# RadioStationController::selectRandomJingle research

This inactive C1 source records a two-probe reconstruction of `_ZN22RadioStationController18selectRandomJingleEi`.
Miami retail Thumb `0x36da91` covers 126 selected bytes and 61 instructions.
Both probes score 97.21311% on both raw objdiff sides and produce byte-identical
1,252-byte ELFs. C1 keeps the simpler refill loop. Fifteen nonrelocation bytes
differ, and no linked or production proof was attempted. This archive earns
zero function, code, data, dependency and complete-unit credit.

## Primary evidence and limits

The complete 126 bytes and all 61 instruction rows agree between Miami Ghidra
MCP and retail ELF. The selected symbol is Thumb throughout. The exterior
`c046` belongs to the alignment gap and is excluded. The only direct caller in
the static xrefs is `SoundManager::_getRadioTrack(int)`. Its full 238 bytes
were verified. It forwards the station argument to the controller embedded at
`SoundManager+0x25c` and returns the selected word. The selector is exported.

| Storage view | Offsets |
| --- | --- |
| Radio controller | Queue pointer array +0x14, station pointer array +0x18 |
| Station queue | Jingle array +0x08, signed remaining count +0x0c |
| Source station | Signed jingle count +0x00, jingle array +0x04 |

Both constructor variants and the station reader establish the four-byte
elements and allocation sizes. The source uses only the consumed layout.
Full C++ class definitions and original typedefs remain unestablished.

The routine refills only when the count is zero. It compares the source count
as signed, rereads it on each copy, then calls the RNG before fetching the
divisor. It selects the signed remainder, decrements the remaining count and
shifts entries left in increasing order, reloading the destination queue and
its count. The original last slot is left alone. The implementation requires a
valid station index, live arrays, a positive divisor after refill, initialized
storage for the sampled count, and an in-range signed remainder. The selector
contains no divisor or buffer-capacity checks. Invalid storage and modulo-zero
behavior are outside the reproduced C++ domain.

The native RNG call at +0x3e targets `glitch::os::Randomizer::rand` at Thumb
`0x4a2f3d` (80 bytes). The RNG uses its own seed and GOT entry. The selector
has no direct GOT or literal accesses. The +0x4a BLX targets the ARM PLT
`__aeabi_idivmod` stub at `0x27ed30` (12 bytes), authenticated by its
`R_ARM_JUMP_SLOT` at `0x673eb0`. The original object uses one canonical
`R_ARM_THM_CALL` relocation per helper. Both validate and appear at their
retail offsets. The reference covers all 126 original retail bytes with a
Thumb mapping at zero. Its 128-byte section has two exterior alignment bytes,
and the whole reference ELF is relocation-free.

## WCH source and compiler history

The same mangled function is marked matched in the WCH catalogue (Thumb
`0x3520c1`, 130 bytes). The reuse lead is
`src/game/ai/RadioStationController.cpp:150` at
`69988911f45f44aa0abe5305ed57be7161e1d984`, Git blob `76bd653be0c9fa6efe2c4d5d543b4e1356d98a5f`.
Its header and Randomizer declaration are also pinned in the research
manifest. Source provenance comes from Git and the pinned WCH ELF. Live WCH
MCP was unavailable. The WCH contributors’ [MIT notice](../../src/game/world/WCH-LICENSE.txt)
is retained.

| Candidate | Source edit | Selected bytes | Raw objdiff left / right |
| --- | --- | ---: | ---: |
| C1 | WCH refill loop with the observed Miami RNG and storage | 126 | 97.21311% / 97.21311% |
| C2 | Explicit signed entry guard and bottom-tested refill | 126 | 97.21311% / 97.21311% |

| Candidate | Compiled source SHA-256 | Original ELF SHA-256 | Selected SHA-256 |
| --- | --- | --- | --- |
| C1 | `edf089b38db9f5f288a2f06f6dcfaf2bb7c87d96f0e24894f58729665f3bddef` | `340d3edc450f155bb08f73ca033024fd1d6a1ab8f5fcc63be9fe995908559a6a` | `bbee28cd148ae04d06555c29710ab46125018802ffd5362b28636091f6c746cf` |
| C2 | `1103ade81367413798d6ab0f374ac6d86d6c61ecd1ad87b0645058abcd282151` | `340d3edc450f155bb08f73ca033024fd1d6a1ab8f5fcc63be9fe995908559a6a` | `bbee28cd148ae04d06555c29710ab46125018802ffd5362b28636091f6c746cf` |

Both GCC 4.4.0 invocations exited 0 with empty stdout. Original stderr of
604 bytes for C1 and 1,812 bytes for C2 records internal Cygwin fork recovery.
The coordinator issued no external compiler retry. The 11 flags were identical.
From the repository root with the historical compiler on PATH, the archived
C1 source can be compiled outside the active build:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/audio/RadioStationControllerSelectRandomJingle.cpp -o build/radio-station-controller-select-random-jingle.o
```

The refill latch reverses the native compare operands and uses the complementary
signed condition to reach the same branch target. After modulo, the only
remaining instruction change is a consistent r2/r3 role exchange through the
shift exit. The explicit C2 loop lowered to the same ELF. Further probes need
new compiler or original-source evidence about those two regions.
