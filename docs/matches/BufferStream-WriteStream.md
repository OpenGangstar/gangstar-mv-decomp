# BufferStream::Write(Stream&, int)

The stream overload has Thumb entry `0x3691e1` and occupies 92 bytes at
`[0x3691e0, 0x36923c)`. Miami symbol 51952 is distinct from the
[pointer overload](BufferStream-Write.md). At load bias `0x10000`, Ghidra
recovers 78 instruction bytes at `0x3791e0`. The retail symbol also includes
a two-byte alignment NOP and three literal words at offsets 80, 84 and 88.

## Behavior and source

The method receives the destination in r0, a source stream in r1 and a signed
count in r2. When the requested end exceeds the current size but fits within
capacity, the method extends the size. If the end exceeds capacity, it calls
`ReserveBuffer` only for owned storage. Neither over-capacity path writes
the size directly. The virtual read at offset 54 uses slot +12 and passes
the buffer base, even when the current position is nonzero. The method
ignores the read result, reloads the position and adds the requested count.

The partial layout identifies data at +0x40c, size at +0x410, capacity at
+0x414, position at +0x418 and ownership at +0x41c. The BufferStream table
at `0x651550` contains this method at +36. No direct caller was recovered.
The dynamic source type and full class layout remain uncertain. The working
declaration assumes a void return, adequate writable storage, a valid
source stream and representable signed arithmetic.

The method body comes from lines 74–82 of `src/game/persistence/BufferStream.cpp`
in gangstar-wch-decomp commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
The isolated declarations follow Miami's verified pointer overload and the
WCH Stream and BufferStream headers. The [MIT license](../../src/game/rendering/WCH-LICENSE.txt)
applies. The WCH linked function at Thumb `0x34e461` matches its own
88-byte retail span. Miami uses different registers and branches to
a separate size store. The WCH comparison supports structural reuse.

## Private comparison

One GCC 4.4.0 compilation used the eleven flags from the Miami
[Seek unit](BufferStream-Seek.md). The original compiler object matches
88 fixed bytes. Its only relocation is a Thumb call at +72 with implicit
addend −4. The raw comparison with the stock EABI4 reference scored
99.88095% on each side. The only argument difference was the unresolved
`ReserveBuffer` operand, reported as `R_ARM_THM_PC22` (type 10).

The ordinary link placed the section at `0x3691e0` and resolved the call
directly from `0x369228` to Thumb `0x369169`. All 92 bytes equal Miami
retail. Linked Objdiff measured 100% on each side. Each report covers
39 Thumb rows including the NOP and three literal words per side.

| Private evidence | SHA-256 |
| --- | --- |
| Compiler object | `23d18791c6fd3bea86158cb7c5ef625f8f78899c5d68095c7d771ab09a97fb0a` |
| Normal linked ELF | `2e3de3baab5115ac095f70cac7dec3a385b118da67bbe983376e1d43ce9bc62f` |
| Full linked and retail selection | `25f558cdeaa62b52649edf96647f4df4b9ae10211aa2f71406eba72eadd5597e` |
| Raw Objdiff report | `268ef41eeeee507e5c33c3949499f29e92bd0968ffb2a1f03b2694ccf3a2154f` |
| Linked Objdiff report | `25a83d922f33e84f2bd8d968b849ea8694142c956806b83d4720ea16aa1371b5` |
| Owner review | `91bc9b04bb4e229f4025f3cfdc904acc22a3243da22dab371b6d5c473876ebbb` |
| Independent review | `7d489c8ee463a2516caa0bad003c585df4f32b128116b6a2cd367e42688d797d` |

Fresh production compilation, recording, rebuild and retail-free replay reproduced
the complete compiler object, normal image and 92-byte selection. The historical
private reports above remain provenance, not substitutes for those production
gates. See [cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
The helper, table and in-symbol literals carry no separate credit.
