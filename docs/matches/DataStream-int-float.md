# DataStream integer and float readers

The selected persistence functions are `_ZN10DataStream7ReadIntEv`, Thumb
`0x369665`, 62 bytes, and `_ZN10DataStream9ReadFloatEv`, Thumb `0x3696a5`,
58 bytes. Complete raw retail hashes are
`f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809`
and `b7763af7fa366624737897674fe0554125623697976ca3aea8cbd4cd72b37d72`.
The supported retail image is SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.

## Reference and source

The related source is West Coast Hustle commit
`69988911f45f44aa0abe5305ed57be7161e1d984`,
`src/game/persistence/DataStream.cpp`, `DataStream.h`, and `Stream.h`.
Its `config/functions.tsv` marks both matched: ReadInt is 66 bytes at
`0x34e961`, ReadFloat is 64 bytes at `0x34e85d`. The reference manifest is
`config/matches/data-stream.json`. These matched relatives supply source
leads and declarations, not proof of Miami byte identity.

The isolated source is `src/game/persistence/DataStreamIntFloat.cpp`.
The retained MIT notice is `src/game/rendering/WCH-LICENSE.txt`.
It follows the reference's byte-permutation expression and its float/int
union, using the same partial storage/virtual-dispatch view as the already
verified Miami short readers. Other virtual methods and complete class
declarations remain unproved; this is not a complete combined-library ODR
or class-interface reconstruction.

## Fresh actual MCP evidence

Before source reconstruction, actual MCP supplied program identity,
both complete raw spans, signatures, all 31/29 instructions, decompilations,
incoming references and calls, and outgoing references for every listed
instruction. Pagination captured all 307 direct ReadInt callers and all 28
ReadFloat callers. The related DataStream::Read(void*,int), both 68-byte
constructors, the 44-byte vtable, and representative float callers were
retrieved independently. Raw memory spans were compared to the pinned
ELF and agree exactly. The local capture is
`build/datastream-int-float/mcp.json`. No Ghidra writes were made.

Both functions dispatch `Read(buffer,4)` through this object's virtual
table at byte displacement 12. They ignore the read return value, inspect
the byte at this+12, and either return the loaded word or permute its four
bytes. ReadInt initializes its 32-bit stack local to zero; ReadFloat does
not initialize that local. The source preserves that distinction rather
than introducing a different short-read behavior.

Both save r4/lr and reserve 8 additional stack bytes; the local is at final
sp+4. Each has one indirect BLX, internal conditional/return branches, and
no direct calls, strings, literal pools, globals or link relocations.
The constructor independently stores Stream* at this+8, copies its open
flag to this+4, and writes order==BigEndian at this+12. The original
vtable at retail 0x651580 has destructor pair, Close, then Read at its
address-point+12. That Read entry is Thumb 0x3695e9; its independently read
body forwards to the contained Stream through its own corresponding slot.

Ghidra guesses uint returns for both readers. Actual ReadFloat returns
the 32-bit payload in r0, without integer-to-float conversion or VFP
operations. Fresh callers SaveGame::BlockV3D::Read and
Structs::SceneCamera::Read store r0 directly into 32-bit vector/camera
fields. The source's float declaration follows the matched WCH signature
and expresses raw result-bit transport under the tested soft-float ABI;
the mangled name itself does not encode this ordinary return type.

## Compiler verification

Three bounded candidates were tested after the coordinator granted the
compiler gate. Candidate 1 copied the reference's four byte-permutation
terms and used `-mtune=xscale`, supported by the short reader's scheduling.
It produced the right 62/58-byte sizes and matching read paths, but differed
in its byte-swap computation order. Candidate 2 grouped the two outer-byte
terms first, following the observed computation. GCC reassociated that
expression into the same unmatched bytes. Candidate 3 retained this source
and added `-fno-tree-reassoc`. The compiler then preserved the expression's
grouping and both complete functions matched. No instructions or outputs
were injected or patched.

The verified per-unit flags are:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-tree-reassoc
```

These flags reproduce this pair; they do not recover every original build
setting. The source's integer/union declaration and signed mask operations
follow the reference and tested legacy compiler behavior. This body match
does not establish a portable replacement for every original API contract.

The scoped verifier imports the current main tools, selects only this
pair, and writes its outputs under the worker's ignored build directory.
Successful terminal output, exit status 0:

```text
OK _ZN10DataStream7ReadIntEv: 62 bytes at 0x369665 (compiled and linked)
OK _ZN10DataStream9ReadFloatEv: 58 bytes at 0x3696a5 (compiled and linked)
```

Both relocatable symbols and linked symbols equal the complete retail
hashes above. Neither object nor linked image has any relocation. The
compiler input sections are 64/60 bytes, including a two-byte trailing NOP
outside each symbol. Only the 62/58-byte symbol extents count; that padding
earns zero credit. GNU ld places both symbols at their exact retail Thumb
values. Object and linked ELF flags are 0x05000000.

Objdiff 3.8.1 reports 100.0% for both selected functions using both the
raw object and linked ELF as base. The proposed normal objdiff entry uses
the raw object because no unresolved call bytes remain. This unit needs
no external binding or GOT capability. The total proposed new game-code
extent is 120 bytes; full-unit completion, data, padding, other class
methods, and reference-game similarity earn no additional credit.

Reproduction and evidence are local under `build/datastream-int-float/`:
`verify.py`, candidate logs, all three object snapshots, and candidate 3's
`proposed-unit.json`, `proposed-objdiff-unit.json`, `records.json`,
`objdiff-object.json`, `objdiff-linked.json`, actual target/object/linked
images, and retained best source. The legacy driver printed transient
fork retries on some attempts but completed ordinary compilation; the
successful comparison and terminal exit status are preserved separately
from that environmental output. No shared configuration was changed by
the worker. Coordinator integration must independently rerun repository
gates and the complete retail build.

## Coordinator integration

The coordinator independently reran the complete retail record: all seven
selected stream functions match their complete retail extents, adding 192 code
bytes while preserving the previous 83 matches. Confirmed per-function facts
were appended through Ghidra MCP and read back successfully. Existing comments
were preserved; no speculative class definitions or signatures were installed.
The shared ABI research is documented in ../STREAM-DATASTREAM-ABI.md.
