# Structs NPC reader

Status: first readable C++ candidate produces all 240 selected linked bytes
exactly. Coordinator integration and independent checks govern progress credit.

src/game/core/StructsNPC.cpp adapts WCH commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/world/GameObjectManager.cpp and ObjectData.h. The MIT notice remains
in src/game/rendering/WCH-LICENSE.txt. The pinned cross-game comparison maps
Miami to the matched same-symbol WCH function at Thumb 0x3153a5, 120 bytes.
WCH reads eleven additional integer fields after its 72-byte Basic prefix.
Miami instead has the independently observed 64-byte Basic prefix and reads
26 additional fields: seventeen integers, eight floats and a string pointer.
The source retains the read pattern while following actual Miami types/order.

The target is _ZN7Structs3NPC4ReadER10DataStream, weak Thumb 0x29de31,
240 bytes, complete retail SHA-256
3a081aff1a660decdf869025c98dd9c8597544775a5ff278dd20142a82074345.
Its full instruction span is 0x29de30..0x29df1f, including the final return.
Actual Ghidra MCP at 127.0.0.1:8084 supplied complete metadata, memory,
disassembly/decompilation, incoming refs, callers/callees and outgoing refs
from every instruction before source reconstruction. The same fresh capture
also retrieves Basic and the three stream helpers. It is retained in
build/structs-npc-mcp.json, with complete ELF identities/bytes/hashes in
build/structs-npc-elf.json. Ghidra addresses add 0x10000 to retail addresses.
No Ghidra writes were made.

The function saves r4/r5/r6/lr, preserves this and stream, and first calls
Basic with unchanged this. It reads integers at offsets 64,68,72,76,80,84;
a string pointer at 88; integer 92; float 96; integer 100; float 104;
integer 108; floats 112,116,120,124; integers 128,132; float 136;
integer 140; float 144; and integers 148,152,156,160,164. The single identified
direct caller is GameObjectManager::LoadGameObject. All 27 calls are ordinary
direct calls. The selected body has no literal pool, local string, global/GOT
read, indirect call, conditional branch, jump table or numeric conversion.

The helper pins are independently verified from the actual retail image:

| Helper | Retail Thumb | Bytes | Complete SHA-256 |
|---|---|---:|---|
| Basic::Read | 0x29db55 | 108 | a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267 |
| DataStream::ReadInt | 0x369665 | 62 | f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809 |
| DataStream::ReadFloat | 0x3696a5 | 58 | b7763af7fa366624737897674fe0554125623697976ca3aea8cbd4cd72b37d72 |
| DataStream::ReadAndAllocateString | 0x3698d5 | 72 | 273e2d21c9c0cfc68d103119a448d1632362677add2483443c77642b7b6709c8 |

No helper body is compiled and no helper credit is added. Float results are
stored as returned soft-float register bits; no fixed-point conversion is
copied from another title. The string helper hides allocation internally,
so this selected function has no allocator filename or unsupported GOTOFF
context of its own.

The source preserves WEAK FUNC for the selected definition and ordinary GLOBAL
undefined helper declarations for the strict pinned-call validator. That call
view does not prove original weak-preemption behavior or a combined-library
ODR claim. The opaque Basic prefix encodes observed offsets rather than every
original member or inheritance detail. Additional unknown labels name offsets,
not inferred gameplay meanings. Word/pointer/float fields are four bytes under
the configured ARM ABI, with no virtual table or hidden return buffer. Complete
allocation extent, runtime object semantics and a shared class header remain
outside this isolated body proof.

The proposed unit is build/structs-npc-unit.json and the ignored harness is
build/structs-npc-verify.py. The harness imports current main tools through
PYTHONPATH and scopes only its own in-process ROOT/CONFIG. Initial flags are
GCC 4.4.0 -O2, ARMv5TE Thumb PIC, function/data sections, no exception/unwind
tables and xscale tune. All 27 canonical call relocations and actual helper
fingerprints must pass before complete linked bytes are compared at the
pinned address. The first candidate completed with terminal exit zero. GCC's
internal Cygwin heap retry is retained in the terminal output; it did not
require a source or flag change. No shared tools, headers or configuration
changed.

The complete 240-byte raw symbol span has SHA-256
ecd245cfb07752b1e5967b4984256892a5d3f3e1ba819e752a284d8b2ba62f5d;
its unresolved canonical call words are not retail-exact bytes. The linked
span has the retail SHA-256 listed above at the pinned address, with all
27 call relocations validated before comparison. Actual evidence/config are
build/structs-npc/evidence.json and config.json. Original compiler and linked
outputs are build/structs-npc/base/structs-npc.o and structs-npc.elf; retail
reference object is build/structs-npc/target/structs-npc.o.

Objdiff reports raw relocation-aware 98.548386% in
build/structs-npc/object-objdiff.json and linked 100% in
build/structs-npc/linked-objdiff.json. The linked comparison uses the actual
reference object against the unchanged actual linked ELF. No padding,
helper body, context data or adjacent function earns selected-byte credit.

## Coordinator integration

The coordinator refreshed live MCP context and independently reran the complete
pinned-retail record and rebuild. NPC, WriteShort and WriteUTF reproduce all
322 selected bytes while preserving the previous 102 game matches. Coverage
is 105 of 8,045 functions and 2,658 of 918,742 code bytes. Data, dependencies,
padding and complete units earn zero additional credit. All three functions
pass the full project objdiff report at 100%; NPC and UTF use their original
linked images and WriteShort uses the raw object. Confirmed comments were
appended through MCP and read back without replacing existing comments or
installing speculative shared types/signatures. Independent reciprocal
reviews validated source, complete selected bytes, canonical calls, strlen
ARM PLT/import evidence, dependency pins, provenance and ABI limitations.
