# Structs vector, marker, item and rocket readers

Status: all four complete linked bodies independently verified against retail,
with original object call relocations validated; coordinator review/integration
pending. The selected extents total 164 bytes, excluding helper/context bytes.

## Reference and Miami differences

The four isolated sources in src/game/core/StructsSVector3.cpp,
StructsMarker.cpp, StructsItem.cpp and StructsRocket.cpp adapt WCH commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/world/GameObjectManager.cpp and ObjectData.h. The MIT notice remains
in src/game/rendering/WCH-LICENSE.txt. Miami's catalogue attributes these
functions to game/core; the source directory follows that classification.

Main build/cross-game/wch-to-mv.json maps each function by unique same-symbol
correspondence. The status record pins the WCH commit and marks all four as
matched game code. WCH SVector3 is Thumb 0x3150b1, 36 bytes; Marker 0x31541d,
48 bytes; Item 0x31544d, 56 bytes; Rocket 0x315355, 80 bytes. These mappings
are source leads, not proof that Miami has identical layout or instructions.

Miami's SVector3 reader still consumes three integers. Marker and Item follow
the same base-then-extra-fields pattern, but use Miami's smaller base offsets.
Rocket reads seven additional integers, whereas the WCH body reads six.
The seventh call/store is preserved from Miami rather than copying WCH's count.

## Fresh actual context before source

Actual Ghidra MCP at 127.0.0.1:8084 supplied complete metadata, all instructions,
complete memory extents, decompilation, incoming refs, callers/callees and
outgoing references from every instruction for each target. The full capture
is build/structs-readers-mcp.json. Fresh independent GameObjectBasic::Read and
DataStream::ReadInt contexts are in build/structs-readers-related.json. Complete
ELF symbol bytes, hashes, modes and linkage are in build/structs-readers-elf.json.
Ghidra addresses add 0x10000 to retail addresses. No Ghidra writes occurred.

| Symbol | Retail Thumb | Bytes | Complete retail SHA-256 |
|---|---|---:|---|
| _ZN7Structs8SVector34ReadER10DataStream | 0x29db0d | 32 | f3542598151bf916f4375e7bc1ff395f19217496933b9590097fde522a94d76c |
| _ZN7Structs6Marker4ReadER10DataStream | 0x29dbc1 | 28 | 9bc546cc8ac11f083259a629b126f7988ca905caf46792df26e3f529a7c6983f |
| _ZN7Structs4Item4ReadER10DataStream | 0x29dbdd | 36 | 20dff9da4023797a8adbde509c979095304a23dfa791708b38395d50b1539404 |
| _ZN7Structs6Rocket4ReadER10DataStream | 0x29dc01 | 68 | 894dc15cdadb79a63ba5b2e0448fcf12c9761b62b7c339137a0af07853fc70f4 |

SVector3 saves r4/r5/r6/lr, preserves this and the stream, and performs three
ReadInt calls, storing returned words at this+0, +4 and +8 in that order.
Its seven incoming callsites include Basic's two vectors, SpawnZone's two,
EnvZone's two and SceneCamera's one. Marker calls Basic with unchanged this,
then reads and stores integers at +64 and +68. Its callers are the object
loader, Item and Checkpoint. Item calls Marker with unchanged this, then reads
and stores integers at +72, +76 and +80. Rocket calls Basic with unchanged
this, then performs seven ReadInt calls/stores at +64 through +88 in four-byte
steps. Item and Rocket each have one identified object-loader caller.

The latter three also save r4/r5/r6/lr and preserve this/stream. Every selected
byte through the final pop PC is an instruction. There are no literals,
strings, globals/GOT reads, indirect calls, local conditional branches or
jump tables in these selected bodies. Reference arguments follow the ordinary
pointer ABI in r1; this is in r0, and no hidden return buffer is used.

## Pinned dependencies and storage limits

All four depend on _ZN10DataStream7ReadIntEv, Thumb 0x369665, 62 bytes, SHA-256
f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809.
The fresh helper body initializes a four-byte local, reads through vtable slot
12, applies the endian flag at this+12 and returns the word. Its source return
type follows WCH int; the observed word bits do not establish a different type.

Marker and Rocket additionally depend on _ZN7Structs15GameObjectBasic4ReadER10DataStream,
Thumb 0x29db55, 108 bytes, SHA-256
a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267.
Item depends on Marker, using its complete 28-byte fingerprint above. These
helpers are external declarations in each verification unit, with no helper
body compiled and no additional helper credit from these units.

Fresh Basic code writes type/name at +0/+4; integer words at +8,+12,+16,+20;
string pointers at +24/+28; an integer at +32; two SVector3 records at +36
and +48; and a final integer at +60. This supports a 64-byte observed base,
instead of WCH's 72-byte base with a third vector. The derived readers call
their bases without pointer adjustment and start their own fields exactly
after the observed base extents. These layout facts were shared with the
independently assigned Basic/Spawn worker before compilation.

The derived source views reserve sixteen opaque words for Basic and use
unnamed integer fields at the observed additional offsets. These spans do
not reconstruct every base member, original field name, allocation extent or
complete hierarchy. SVector3's X/Y/Z names follow WCH; three returned 32-bit
words and their offsets are independently observed. No constructors, virtual
methods, vtables, runtime validation or speculative field meanings are added.

All four retail definitions are WEAK FUNC. Selected source definitions retain
that weak attribute. External helper declarations in separate units are ordinary
GLOBAL imports, as required by the existing strict relocation validator; the
pinned retail helper may itself be weak. The absolute binding resolves a fixed
observed target for byte comparison. This isolated call view does not establish
the original translation-unit weak-preemption behavior or a runnable combined
program. Complete declarations and ODR reconciliation remain separate work.

## Completed verification

build/structs-readers-units.json records four separate proposed units, preserving
external dependencies even for Marker/Item. The ignored harness
build/structs-readers-verify.py imports current main tools through PYTHONPATH
and scopes only its in-process ROOT/CONFIG. The first candidate for every
function passed with GCC 4.4.0 and:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The harness called retail_records, verify(retail=elf) and prepare_targets.
Every canonical source call relocation, opcode and -4 addend passed the existing
validator before complete linked bytes were compared at each retail address.
The original selected definitions retain WEAK FUNC linkage. Helper imports
are undefined GLOBAL; no helper body or compiled definition is replaced.

```
OK _ZN7Structs8SVector34ReadER10DataStream: 32 bytes at 0x29db0d (object relocations validated; linked bytes exact)
OK _ZN7Structs6Marker4ReadER10DataStream: 28 bytes at 0x29dbc1 (object relocations validated; linked bytes exact)
OK _ZN7Structs4Item4ReadER10DataStream: 36 bytes at 0x29dbdd (object relocations validated; linked bytes exact)
OK _ZN7Structs6Rocket4ReadER10DataStream: 68 bytes at 0x29dc01 (object relocations validated; linked bytes exact)
```

Actual scoped configuration/evidence are build/structs-readers/config.json and
evidence.json. Complete raw symbol-span hashes and objdiff diagnostic scores are:

| Unit | Complete raw symbol-span SHA-256 | Raw objdiff | Linked objdiff |
|---|---|---:|---:|
| structs-vector | 78964870f393001a12838a7a4ca6699f110eb7b4026d30dd48181c8980402d2b | 98.84615% | 100.0% |
| structs-marker | c0cfe947686a295ae8e94b9e4f120f3bb32485c5d182abcee871c27a980643fe | 98.63636% | 100.0% |
| structs-item | 8201aef9a0308441c8e608e9d53da9f3218c2def8f88edb2000f5b6bbd3b8ddb | 98.57143% | 100.0% |
| structs-rocket | 9369ff98fbb867389c9c232312c02c690573b2a4f80fd2a8bdedbc7ccc3db790 | 98.46154% | 100.0% |

Complete linked hashes equal the corresponding retail hashes in the earlier
table. Objdiff-cli 3.8.1 one-shot reports compare independent target/UNIT.o
against base/UNIT.o and base/UNIT.elf. Actual reports are
build/structs-readers/UNIT-objdiff-object.json and UNIT-objdiff-linked.json.
These are one-shot diagnostics; project-mode parser compatibility is a separate
integration check. Raw objects retain unresolved calls and are not retail-exact.
Similarity never establishes a match; the full linked hash comparison does.

Complete raw symbol bytes, in vector/marker/item/rocket order:

```
70b5041c081c0d1cfff7feff2060281cfff7feff6060281cfff7feffa06070bd
70b50d1c041cfff7feff281cfff7feff2064281cfff7feff606470bd
70b50d1c041cfff7feff281cfff7feffa064281cfff7feffe064281cfff7feff206570bd
70b50d1c041cfff7feff281cfff7feff2064281cfff7feff6064281cfff7feffa064281cfff7feffe064281cfff7feff2065281cfff7feff6065281cfff7feffa06570bd
```

Complete exact linked bytes, in the same order:

```
70b5041c081c0d1ccbf0a6fd2060281ccbf0a2fd6060281ccbf09efda06070bd
70b50d1c041cfff7c5ff281ccbf04afd2064281ccbf046fd606470bd
70b50d1c041cfff7edff281ccbf03cfda064281ccbf038fde064281ccbf034fd206570bd
70b50d1c041cfff7a5ff281ccbf02afd2064281ccbf026fd6064281ccbf022fda064281ccbf01efde064281ccbf01afd2065281ccbf016fd6065281ccbf012fda06570bd
```

All compiler, assembler and linker processes terminated with exit 0. Transient
Cygwin fork warnings recovered through internal retries. The compiler gate was
released immediately; no additional candidates were needed. No shared tools,
headers, configuration, registry, commits or Ghidra state changed.

## Coordinator integration

The coordinator refreshed live Ghidra MCP context and independently reran the
complete pinned-retail record. All seven selected functions reproduce their
complete extents, adding 392 code bytes and preserving the previous 90 game
matches. Coverage is 97 of 8,045 functions and 1,944 of 918,742 code bytes.
Data and complete-unit credit remain zero. Confirmed comments were appended
through MCP and read back; existing comments were preserved. No speculative
shared types or signatures were installed. Independent review validated the
five reader bodies and dependency pins; the stream writer source retains its
legacy aliasing limitations. SpawnPoint remains an unverified research candidate.
