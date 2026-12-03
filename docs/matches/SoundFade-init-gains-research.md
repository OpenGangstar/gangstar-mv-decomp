# SoundFade gain-table initialization research

The selected Miami function is `_ZN9SoundFade13InitFadeGainsEi`, Thumb
`0x36b359`, with a complete 184-byte retail extent and SHA-256
`8a94936f880032d232e3a4d353588a635821a26e2f8ade166f5a4b24ee13058d`.
Fresh actual Ghidra memory, 68 instructions and every instruction reference
are retained in `build/sound-fade-init/mcp.json`. Its code ends at offset150,
followed by two alignment bytes and eight literal words. No compiler or
linker has been run for this target, and this research earns zero credit.

The unique pinned West Coast Hustle reference is the matched
`SoundFade::InitFadeGains(int)` in `src/game/vehicles/CarSounds.cpp` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. Actual Git blob and SHA-256 pins,
including its per-unit compiler configuration, are recorded in
`build/sound-fade-init/wch-source-pins.json`. Its GCC4.2.1 flags are reference
settings, not proof of Miami flags or transferable instruction bytes.

Miami stores the supplied count through `SoundFade::s_nbFadeFrames` at
`0xaa9450` and the allocation result through `SoundFade::s_fadeGains` at
`0xaa944c`. Both are distinct four-byte GLOBAL OBJECT/default symbols in
both original symbol tables, allocated in section16 `.bss`. Their GOT
slots `0x67469c` and `0x675b44` each have a unique anonymous RELATIVE
relocation with the corresponding original address. These are storage
identities; their runtime values and pointee allocation are not supplied
by this evidence. The original symbol and relocation records are retained
in `build/sound-fade-init/retail-proof.json`.

The GOT-origin literal at offset152 is `0x30881a`, added using the actual
Thumb ADD-PC instruction at offset18 with architectural PC `0x36b36e`.
The result is `0x673b88`. Literals at offsets156 and172 select the two GOT
slots. Offset164 is the GOTOFF-like filename displacement `0xfff514b8`,
resolving to `0x5c5040`: the 58-byte NUL-terminated original CarSounds.cpp
filename. The allocator receives `(frames+2)*4`, that filename, line263,
and allocation type2. This is actual `_Z11CustomAllocjPKcii` at
`0x281521`, size72, rather than an unrestricted ordinary new-array call.

Miami calculates the float step using float pi divided by float(frames+1),
stores `(frames+2)` samples, and uses float `sinf`, float addition and float
multiplication. The WCH reference uses double `sin` and double arithmetic
for the sample expression. Miami's first sample is precomputed as zero
from literal -1 before the first sinf call; later iterations advance the
angle and reload the static allocation pointer. A decompiler expression
alone does not establish that ordering. Related actual allocator,
StartFade, Clean and the sole caller InitOnOffCrossFadeGains captures are
retained separately in `build/sound-fade-init/related-mcp.json`.

The current verifier profiles do not implement these two BSS identities
or this caller's GOT and filename roles. Existing Camera,
Player and Application storage profiles cannot be reused as caller
acceptance. Any later source/object experiment would need an original
complete relocation inventory before proposing a separate closed context
profile. This target is therefore deferred before source reconstruction;
no active unit, synthetic storage, data credit or match claim is added.

All current capture scripts and evidence remain useful reproducibility
inputs. No obsolete file or directory was identified or deleted.

## Committed reference pins

Reference commit: `69988911f45f44aa0abe5305ed57be7161e1d984`. Coordinator independently verified
the complete MCP/retail extent, both ELF storage identities and unique GOT
relocations. No runtime BSS value or allocation payload is claimed. The original
58-byte filename span has SHA-256 `dd4eb1c886f0b7c3a14cf21fd6cb3bd1acff2820f06acfc80a6bb9ef41c2169a`.

| File | SHA-256 | Git blob |
| --- | --- | --- |
| `src/game/vehicles/CarSounds.cpp` | `312b3c4ef3294b29f6c6d7d924ce2d45b3f0677cf10aa5ed4ba5fa2b210a2a60` | `bc22ebe8a13b5cb480a2f64106dbbcf509852d84` |
| `config/matches/car-sound-callbacks.json` | `2f11d149e3ffdd5377a594899ac27c9d1912d33684a2b618c7ad3317c02b2864` | `eb9be635696208c8c345c282e2349fb1b2b2832f` |
