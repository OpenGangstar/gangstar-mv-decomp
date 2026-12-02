# SoundFade scalar getters

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/vehicles/CarSounds.cpp. Its matched implementation declares a
float gain, int remainingFrames and int fadeState at offsets 0/4/8.
The cross-game report identifies all three Miami getters as exact
counterparts with bytes_and_symbol evidence. Reference license remains
in src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP on port 8084 reports the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Its image base is 0x10000. MCP retrieved exact instructions, body memory,
boundaries, calling-convention labels, decompiler guidance, incoming
references, call graphs and outgoing instruction references.

| Getter | Retail Thumb symbol | Ghidra body | Loaded word offset |
| --- | --- | --- | ---: |
| GetNbRemainingFades | 0x36a2b9 | 0x37a2b8 through 0x37a2bb | 4 |
| GetState | 0x36a2bd | 0x37a2bc through 0x37a2bf | 8 |
| GetVolume | 0x36a2c1 | 0x37a2c0 through 0x37a2c3 | 0 |

Each four-byte body loads one word into r0 and returns. The bodies have
no calls, string or global references, jump tables, literal pools, stack
accesses or vtable access. Required instruction alignment is two bytes,
and the word loads expect four-byte-aligned object storage.

The two constructors at Ghidra 0x37a2a0 and 0x37a2a8 write zero words at
offsets 8 and 4. Related StartFade at 0x37a2c4 and Update at 0x37a314
confirm counter/state accesses and gain-table transfers into offset 0.
Those functions were inspected through MCP but remain outside this
assignment. All raw MCP responses are local under build/soundfade-mcp-context.json
and build/soundfade-related-mcp.json.

The source models only the three observed words. Reference scalar types
remain provisional. GetVolume returns the first word through r0 with the
configured compiler, establishing the matching soft-float return
representation for this body without establishing the entire game's
floating-point ABI. Ghidra labels the methods thiscall and leaves their
return signatures undefined. The word loads alone cannot prove original
signedness, enum types, gain interpretation, complete class layout or size.

With the existing GCC 4.4.0 ARMv5TE Thumb flags, record and build report:

```text
OK _ZN9SoundFade19GetNbRemainingFadesEv: 4 bytes at 0x36a2b9 (compiled and linked)
OK _ZN9SoundFade8GetStateEv: 4 bytes at 0x36a2bd (compiled and linked)
OK _ZN9SoundFade9GetVolumeEv: 4 bytes at 0x36a2c1 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for each getter. The isolated
assignment adds twelve game-code bytes and zero data or full-unit credit.
All worktree-base matches and the previously submitted audio stubs still
verify. No Ghidra database writes were made by this worker.
