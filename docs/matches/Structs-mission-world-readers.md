# Structs Mission and WorldDescriptor readers

Status: first readable C++ candidate for each target yields complete exact
linked bytes, 152 total. Coordinator integration and independent checks
govern progress credit.

Both selected functions are game/core/pending in the actual Miami catalogue,
config/functions.tsv. The core source directory follows that catalogue label;
class names do not establish a different gameplay-area attribution.

| Selected symbol | Retail Thumb | Bytes | Complete retail SHA-256 |
|---|---|---:|---|
| _ZN7Structs7Mission4ReadER10DataStream | 0x2e55cd | 96 | ae15016ba3ff2938b93967e9b91796cd8c844a0f20ce5b3612396ae4b46225d5 |
| _ZN7Structs15WorldDescriptor4ReadER10DataStream | 0x2b4605 | 56 | 84ae295e6e10d430f9725eead7cd42fc12e2548dd2a3a2eeb6b85da1999aa285 |

Pinned WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984 has matched
game-code counterparts uniquely identified by the same mangled symbols.
The comparison maps Mission to Thumb 0x335e0d/84 bytes and WorldDescriptor
to Thumb 0x322ac1/60 bytes. Source leads are missions/Mission.cpp and
MissionData.h, and world/WorldDescriptor.cpp and WorldDescriptor.h. Adapted
files retain the MIT notice in src/game/rendering/WCH-LICENSE.txt.

Actual Ghidra MCP at 127.0.0.1:8084 supplied complete 96/56-byte memory,
all 37/22 instructions, metadata/decompilation, incoming references,
callers/callees and outgoing references from every instruction before source.
Captures are build/structs-mission-world-mcp.json, related caller contexts in
build/structs-mission-world-related.json, and independently pinned ELF
symbol extents/bytes/hashes in build/structs-mission-world-elf.json. Ghidra
addresses add 0x10000 to the even retail address. No Ghidra writes were made.

Mission performs eleven ordinary direct calls: ten ReadInt and one
ReadAndAllocateString. Integer fields occupy offsets 0,4,8,16,20,24,28,32,
36,40; the only pointer is at12. The WCH field at24 is instead a string
pointer, and WCH stops at32; those differences are not copied. The sole
identified direct caller Mission::load allocates 44 bytes, initializes all
eleven words, then calls the selected reader. That corroborates this record's
observed field extent without establishing every runtime use or field meaning.

WorldDescriptor performs six ordinary direct calls: integer0, string4,
string8, string12, integer16, string20. This matches the WCH field pattern.
Four direct callers are the outer WorldDescriptor path/id constructor pairs.
They construct resource/data streams and pass unchanged this to this reader.
The selected bodies contain no branches, literal pools, GOT/global loads,
allocator filename, virtual dispatch or additional helper implementation.
Neither selected record has an observed vptr or hidden return buffer.

Both selected ELF definitions are WEAK FUNC with default visibility. The
partial source declarations preserve that selected linkage and use ordinary
GLOBAL undefined calls for strict external-call verification. This isolated
call view does not establish original weak preemption or combined-program
ODR behavior. Unknown field names identify offsets rather than inferred
gameplay meaning. Pointer/int widths are four bytes for the configured ARM
ABI; source declarations are not a complete shared runtime class interface.

Only two helper fingerprints are needed: DataStream::ReadInt, Thumb0x369665,
62 bytes, SHA f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809;
ReadAndAllocateString, Thumb0x3698d5,72 bytes, SHA
273e2d21c9c0cfc68d103119a448d1632362677add2483443c77642b7b6709c8.
Fresh helper context and independent retail pins corroborate word/pointer
returns. No helper body, allocation internals or data earns selected credit.

Sources are src/game/core/StructsMission.cpp and StructsWorldDescriptor.cpp;
proposal is build/structs-mission-world-units.json. The ignored harness
build/structs-mission-world-verify.py imports current coordinator tools via
PYTHONPATH and scopes its own ROOT/CONFIG only. First flags are established
GCC4.4.0 -O2 ARMv5TE Thumb PIC/function-data-sections/no exceptions-unwind,
with xscale tune. Up to six meaningful candidates per function are allowed
after explicit compiler gate. Canonical object relocations, helper pins and
complete linked retail-address bytes passed on the first candidate of each.
The harness completed with terminal exit zero, including GCC's retained
internal Cygwin heap retry. All toolchain processes terminated before the
gate was released. No source or flags changed between compilation attempts.

Actual evidence/config are build/structs-mission-world/evidence.json and
config.json. Its base directory contains the unchanged compiler .o and
linked .elf for each unit; target contains retail-reference .o files.
Complete raw symbol-span SHA-256 values are
796cd27dec774b7f6e990465fd184059d3a07c483d33c58a470efc23f51bc18b
for Mission and
8b3b513c4bd0f3494549bcb295818f287261b13f715b667490a512e92dd7b62f
for WorldDescriptor. These unresolved call spans are not retail-exact;
linked spans equal the complete retail hashes above at pinned addresses.

Original linked ELF comparisons against the corresponding reference object
score 100% for each complete function. Raw relocation-aware objdiff scores
are Mission98.51351% and WorldDescriptor98.63636%. Reports reside in
build/structs-mission-world as structs-mission-object-objdiff.json,
structs-mission-linked-objdiff.json, structs-world-descriptor-object-objdiff.json
and structs-world-descriptor-linked-objdiff.json. No diagnostic rewritten
view, copied code, linker filler or output patch was used. Helper bodies,
data, alignment padding and adjacent functions receive no selected credit.


## Coordinator integration

The coordinator independently retrieved complete selected disassembly and
memory through live Ghidra MCP and reviewed the isolated evidence against
the active unit settings. The complete repository retail record verifies
all nine new functions (1,346 bytes) and preserves all 107 previous matches:
116/8,045 game functions and 4,576/918,742 code bytes. There is no game-data
or complete-unit credit. The two preserved main/Module Swap near matches
remain outside active verification units and earn zero credit.

Confirmed selected-function facts were appended through MCP to the original
Ghidra instruction comments without replacing earlier comments, then read
back exactly. The local annotation capture is
build/swap-family-mcp-annotations.json. Source-level partial-layout and ABI
uncertainties remain explicit; no speculative class/type repair was made.
