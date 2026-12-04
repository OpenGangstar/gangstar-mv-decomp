# RadioStationController::selectRandomSong

Miami MCP at loaded 0x37db10 and the pinned retail ELF at Thumb 0x36db11 agree on the complete 126 bytes and all 61 instruction rows. The only selected mapping is Thumb at offset 0. The two bytes `c046` immediately after the symbol are exterior alignment. The per-instruction reference capture covers all 61 instruction starts and has six in-function branch references and two direct call references. The selected extent contains no literals, strings, direct globals, GOT accesses, computed calls or effective relocations.

The entry has an export reference and one known direct in-image caller, `SoundManager::_getRadioTrack` at Thumb 0x36eefd. Its complete 238 bytes and 110 instruction rows agree with retail. On track type 0, loaded 0x37ef5e–0x37ef66 compute the embedded receiver at SoundManager+0x25c, restore the saved station into r1 and call Song. The caller forwards the returned r0 on that path. Type 1 takes the ad path and the other modeled dispatch takes Jingle. This call path supplies no song-specific station bounds check. Consumers of the exported entry outside this ELF remain unknown. Ghidra's provisional undefined return and WCH's named int return are retained as distinct evidence. The 32-bit r0 result is a song ID loaded from the queue.

## Layout and operation

| View | Offset | Observed role |
| --- | ---: | --- |
| RadioStationController | 0x14 | Table of four-byte queue pointers |
| RadioStationController | 0x18 | Table of four-byte source station pointers |
| RadioStationController | 0x1c | Constructor's station count for the tables |
| StationQueue | 0x00 | Pointer to four-byte song IDs |
| StationQueue | 0x04 | Remaining song count |
| Structs::RadioStation | 0x08 | Source song count |
| Structs::RadioStation | 0x0c | Pointer to source song IDs |

The two complete constructor instances are 592 bytes each, of which Ghidra lists 550 instruction bytes. The C2 segment at loaded 0x37dedc–0x37df48 allocates both pointer arrays plus individual 20-byte source and 16-byte queue records. At 0x37df4c–0x37df5c it allocates each song queue array from the current source song count times four. At 0x37df76–0x37dfa0 it copies source songs and initializes the queue count. The full 160-byte station reader has 150 listed instruction bytes. At 0x37dbde–0x37dc14 it reads the source count from the stream, allocates four bytes per song and fills the source array by word loads from the stream. Inlined data bytes in these related bodies are still retained by the full memory capture. The partial declarations cover the fields this method uses. The complete original declarations, signed typedefs and object layouts remain unestablished.

The selected refill runs only at count zero, retains the signed source count, and skips copying when that count is nonpositive. During copying it reloads the source table entry and count from the controller after each store. Its first iteration can reuse the queue fetched at entry, while later iterations reload the queue and the positive exit refreshes it before writing the final count. No compiler scheduling equivalence is assumed for the C++ source. The RNG runs before obtaining the queue and a fresh divisor. The code loads the selected ID, decrements the sampled remaining count and shifts entries from the selected index through the shortened range, consulting the reloaded queue and count. The former last slot is untouched.

The C++ domain requires a valid station index into live controller-owned pointer tables, live source and queue storage, a positive divisor after any refill, initialized counts within capacity and an in-range remainder. The native function has no added bounds or divisor guard. Ordinary signed remainder models the valid case; divide-by-zero and invalid pointer accesses lie outside that C++ domain.

## Real call bindings

- At +0x3e, BL reaches Thumb `glitch::os::Randomizer::rand` (0x4a2f3d, 80 bytes). Live memory confirms its complete extent, including 28 literal bytes outside its 52 instruction bytes. Its own seed relocation lives at 0x676cf8 with R_ARM_RELATIVE pointing to the retail four-byte seed at 0x67d53c. The loaded cell contains 0x68d53c. The selected function does not access this seed directly.
- At +0x4a, BLX reaches the real 12-byte ARM PLT entry for `__aeabi_idivmod` at 0x27ed30. The complete instructions match live memory. The default validator decodes slot 0x673eb0 and authenticates its unique R_ARM_JUMP_SLOT against the undefined function import. The selected function passes r0/r1 and consumes r1, the remainder. Live relocated slot contents are recorded separately from the retail file word.

## WCH provenance and compiler history

WCH marks this exact symbol matched at Thumb 0x3522b1, 130 bytes.
The source is `src/game/ai/RadioStationController.cpp:170` at
`69988911f45f44aa0abe5305ed57be7161e1d984`, Git blob `76bd653be0c9fa6efe2c4d5d543b4e1356d98a5f`.
The header, matched unit, source and retail ELF are pinned. WCH live MCP
was unavailable. The contributors' [MIT license](../../src/game/rendering/WCH-LICENSE.txt)
is preserved.

| Candidate | Change | Compiled source SHA-256 |
| --- | --- | --- |
| C1 | WCH refill loop with Miami field and RNG names | `ef2238eeda45f2e6f8d7bf7cfc3a1d6b55ed06c691c17b61ec1c8cd2e20273ff` |
| C2 | Refill comparison `count > i` in place of `i < count` | `2b233d557c28b8d4b5c6ff9433b863cc0c63647051970d04fbff5f0d0d017810` |

The two GCC 4.4.0 calls produced byte-identical 1,248-byte original ELFs
(`f9c1c92ed8856d375a9d00e0e339abd5eb7be7f1874520d5fbca321af5fcf823`) and identical selected
126-byte symbols (`9f98d8ccb678b6a7050b035739bdfd9a0763a009829fd1b69830e16e082c7725`).
Both exited 0 with empty stdout. Each preserved 604 bytes of stderr from one
internal Cygwin fork recovery. The coordinator made no external retry.
C1 is archived byte for byte because it preserves the reference loop
spelling and C2 did not change the output.

To reproduce C1 from the repository root with the pinned historical compiler on PATH:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/audio/RadioStationControllerSelectRandomSong.cpp -o build/radio-station-controller-select-random-song.o
```

Both original call relocations are canonical and follow the retail layout.
Among the 118 compared nonrelocation bytes, 15 differ at
`0x34`, `0x37`, `0x4e`, `0x50`, `0x54`, `0x58`, `0x5a`, `0x5c`, `0x66`, `0x6a`, `0x6e`, `0x70`, `0x73`, `0x74`, `0x76`. At +0x34/+0x36 the refill
latch reverses the native signed comparison operands and takes the same
successor with the complementary branch. From +0x4e through the shift exit,
the remaining difference is a consistent exchange of r2 and r3. The source
pass is closed pending independent source or compiler evidence about that
allocation. The original byte comparison leaves the 15 differences above.
Raw objdiff against an independently generated reference covering all 126
retail bytes scored 97.21311% on the left and 97.21311% on the right for C1.
One actual CLI report was used. It also applies to C2 because the two
pristine ELFs are byte-identical. The reference has Thumb mapping at offset
0 and no relocations. Its exterior `c046` is outside the selected function.
The score is diagnostic. No linked or production verification was run.
The inactive archive adds zero function, code, data, dependency and
complete-unit credit.
