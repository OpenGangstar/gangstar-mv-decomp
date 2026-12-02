# DataStream byte readers

Selected functions are `_ZN10DataStream16ReadUnsignedByteEv` at Thumb
0x36991d (14 bytes), `_ZN10DataStream8ReadByteEv` at 0x36992d (14 bytes),
and `_ZN10DataStream11ReadBooleanEv` at 0x36993d (16 bytes). Their
combined selected extent is 44 game bytes. The pinned Miami library
SHA-256 is ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

Before reconstruction, actual Ghidra MCP retrieved program identity,
function signatures, complete memory and disassembly, incoming
references, call graphs, pseudocode and outgoing references from every
instruction. MCP addresses are the even retail instruction addresses
plus 0x10000. The complete 14/14/16-byte memory spans equal the pinned
ELF symbols. The 28-byte Stream::Read() dependency and related
DataStream constructor were also inspected. Raw results remain local
in build/datastream-bytes-mcp.json. WCH comparison targets 8375-8377
uniquely map by symbol to matched game-source indices 12501-12503;
correspondence supplied a source lead, not Miami byte-identity proof.

Each body saves r4/lr, reads the wrapped Stream pointer at this+8,
directly calls Stream::Read(), normalizes the returned byte and returns.
ReadUnsignedByte uses logical shifts to zero-extend the low byte;
ReadByte uses an arithmetic right shift to sign-extend it; ReadBoolean
shifts the low byte up, then uses subtraction and carry to return its
nonzero test as 0/1. There are 6, 6 and 7 instructions respectively,
with no local branches, literals, data references, indirect calls or
GOT accesses. No added bounds or open-state checks occur.

MCP records no direct callers for ReadUnsignedByte, one for ReadByte
and twenty for ReadBoolean. All three call the same ordinary Thumb
Stream::Read symbol at 0x36a069. Its complete 28-byte body invokes
virtual Read through slot 12 with a one-byte local and length 1, then
sign-extends that byte. The related constructor stores the wrapped
pointer at this+8, copies the open flag at this+4 and stores the swap
flag at this+12. The partial storage view represents those fields and
an explicit vtable word at +0, without emitting a virtual table.

The source adapts gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h and Stream.h. License
is retained in src/game/rendering/WCH-LICENSE.txt. WCH uses plain char
for Stream::Read and ReadByte; the isolated Miami interface spells
signed char explicitly because the actual instructions prove signed
byte normalization. This return spelling does not change the mangled
names. Scalar byte semantics are established here; complete class
layout, original declaration spelling and ODR consistency with other
partial views require reconciliation before a combined library build.

Source is src/game/persistence/DataStreamBytes.cpp. The only external
binding is the pinned Stream::Read at 0x36a069, size 28; its full-body
hash is recorded in build/datastream-bytes-units.json. The dependency
is context and earns no additional credit in this experiment. Ordinary
C++ calls are used, with no absolute addresses or assembly bodies.

## Verification

The first candidate passed with the established GCC 4.4.0 flags, without
source, ABI-flag or scheduling iterations:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

The scoped harness uses current coordinator modules, selects only this
unit and writes build/databytes. Actual terminal output, exit status 0:

```text
OK _ZN10DataStream16ReadUnsignedByteEv: 14 bytes at 0x36991d (object relocations validated; linked bytes exact)
OK _ZN10DataStream8ReadByteEv: 14 bytes at 0x36992d (object relocations validated; linked bytes exact)
OK _ZN10DataStream11ReadBooleanEv: 16 bytes at 0x36993d (object relocations validated; linked bytes exact)
```

Each object has one canonical unresolved REL Thumb call to the pinned
Stream::Read dependency. Validation checks those relocations before GNU
ld resolves them. Complete linked symbols, including every return and
normalization instruction, equal retail. Their SHA-256 values are:

| Symbol | Selected size | Complete linked SHA-256 |
| --- | ---: | --- |
| ReadUnsignedByte | 14 | b33265a8c4e3c5dab0552680bb1fa6e69605a53a78cf72fb331fe420f0ebdd68 |
| ReadByte | 14 | 813ade87d84cc3936b67de07d733096feecf9569f06b62df495ed46c4a91a422 |
| ReadBoolean | 16 | 97c922b19bc5be70879bbbb13acc5f70173c2f79d9b148b6c0c4aec6df19bd0a |

The Stream::Read dependency hash is
7f02200282bb37aefe2d216e841c614097e0f657a48184ce42343c80e95371c9.
A separately linked reference object was independently checked against
all original 44 retail bytes before reporting. Record evidence is
build/datastream-bytes-records.json, and the successful terminal log is
build/databytes-candidate1.log.

Objdiff 3.8.1 reports object fuzzy match 100%, matched code 44/44 bytes,
and 3/3 functions in build/databytes/object-objdiff.json. This is a
relocation-aware object comparison: the unresolved BL displacements
are not raw retail-byte identity. The full linked-byte verification
above is the match proof. An additional diagnostic linked-symbol view
was attempted using the coordinator's strict objdiff view helper. It
rejected the reference sections' alignment tails with
"objdiff selected section contains unrelated bytes". The helper was
not broadened, no section or instruction bytes were patched, and no
linked-view objdiff score is claimed. Alignment tails outside the 14-byte
function extents earn no credit.

This establishes only three selected game bodies, totaling 44 bytes,
under the pinned dependency and compiler settings. It does not establish
runtime I/O behavior or a complete library. Confirmed annotation
proposals are unsigned byte return for ReadUnsignedByte, signed byte
return for ReadByte, bool return for ReadBoolean, and wrapped Stream
pointer at this+8. No shared headers, tools, configuration, Ghidra
entries, commits or prior evidence were modified for this assignment.

## Coordinator integration

The coordinator independently reran the complete retail record: all seven
selected stream functions match their complete retail extents, adding 192 code
bytes while preserving the previous 83 matches. Confirmed per-function facts
were appended through Ghidra MCP and read back successfully. Existing comments
were preserved; no speculative class definitions or signatures were installed.
The shared ABI research is documented in ../STREAM-DATASTREAM-ABI.md.

The project objdiff entry uses the raw object for relocation-aware comparison.
Using the linked ELF directly additionally fails objdiff 3.8.1 with
`Section 2 (.text._ZN10DataStream11ReadBooleanEv) has non-zero address`.
This parser limitation does not affect the independent complete linked-byte
comparison and grants no extra credit.
