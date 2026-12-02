# Structs checkpoint and scene-camera readers

Status: both complete linked bodies independently verified against retail, with
original object call relocations validated; coordinator review/integration pending.
The selected extents total 102 bytes, excluding helper bytes and alignment tails.

## Reference and Miami differences

The sources are src/game/core/StructsCheckpoint.cpp and StructsSceneCamera.cpp.
They adapt WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/world/GameObjectManager.cpp and ObjectData.h. The MIT notice remains
in src/game/rendering/WCH-LICENSE.txt. Main's cross-game comparison gives each
a unique same-symbol lead; the pinned WCH status marks both matched game code.
WCH Checkpoint at Thumb 0x315585 is 64 bytes, and SceneCamera at 0x315501 is
132 bytes. Miami's independent extents are 46 and 56 bytes.

Checkpoint keeps the reference's base/read-three-integers/read-boolean pattern,
but uses Miami's 72-byte Marker prefix instead of WCH's 80-byte prefix.
SceneCamera differs more substantially: Miami reads three float values directly
through DataStream::ReadFloat, whereas WCH calls ReadInt and converts three
fixed-point integers with a 1/65536 scale. The source follows the actual Miami
call identities and performs no invented conversion. Its Basic prefix is also
64 bytes rather than WCH's 72 bytes.

## Fresh actual context before reconstruction

Actual Ghidra MCP at 127.0.0.1:8084 supplied complete metadata, disassembly,
memory extents, decompilation, callers/callees, incoming refs and outgoing refs
from every instruction. build/structs-spatial-mcp.json contains both complete
targets. Fresh related ReadBoolean, ReadFloat, Marker, Basic and SVector3
contexts are in build/structs-spatial-related.json. ELF identities, complete
helper bytes and hashes are in build/structs-spatial-elf.json. Ghidra addresses
add 0x10000 to retail addresses. All MCP access is read-only.

| Symbol | Retail Thumb | Bytes | Complete retail SHA-256 |
|---|---|---:|---|
| _ZN7Structs10Checkpoint4ReadER10DataStream | 0x29e235 | 46 | 1a5b60d56ca91845897afc5ca8d57616777d4997a55c6302ecdeb15488afd20a |
| _ZN7Structs11SceneCamera4ReadER10DataStream | 0x29e265 | 56 | 163d33065825abde950fd16d27254983434f293702c52a2fd71af8064684b859 |

Checkpoint saves r4/r5/r6/lr, preserves this and stream, calls Marker with no
pointer adjustment, then stores ReadInt results at +72, +76 and +80. It calls
ReadBoolean and stores the returned byte at +84, then returns through pop PC.
Its full span is 0x29e234..0x29e261, including the return instruction. MCP
identifies three direct callsites within GameObjectManager::LoadGameObject.

SceneCamera similarly saves four registers, but keeps this in r5 and stream
in r4. It calls Basic with unchanged this, stores ReadBoolean's byte at +64,
stores three ReadFloat results at +68, +72 and +76, then passes this+80 to
SVector3::Read. Its full span is 0x29e264..0x29e29b, including the return.
MCP identifies one direct object-loader caller. No selected byte is a pool,
string or padding. Neither selected body has globals/GOT reads, local branches,
indirect dispatch, jump tables or arithmetic conversion helper calls.

## Dependencies and ABI limits

| Pinned helper | Retail Thumb | Bytes | Complete SHA-256 |
|---|---|---:|---|
| Marker::Read | 0x29dbc1 | 28 | 9bc546cc8ac11f083259a629b126f7988ca905caf46792df26e3f529a7c6983f |
| GameObjectBasic::Read | 0x29db55 | 108 | a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267 |
| SVector3::Read | 0x29db0d | 32 | f3542598151bf916f4375e7bc1ff395f19217496933b9590097fde522a94d76c |
| DataStream::ReadInt | 0x369665 | 62 | f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809 |
| DataStream::ReadBoolean | 0x36993d | 16 | 97c922b19bc5be70879bbbb13acc5f70173c2f79d9b148b6c0c4aec6df19bd0a |
| DataStream::ReadFloat | 0x3696a5 | 58 | b7763af7fa366624737897674fe0554125623697976ca3aea8cbd4cd72b37d72 |

The float helper reads four bytes through the stream's buffer-read slot and
applies byte swapping as needed. Ghidra renders its return as an untyped word;
the WCH declaration, independently researched helper and soft-float ARM ABI
support float bits returned in r0. The selected camera only stores those bits.
ReadBoolean normalizes Stream::Read's result to zero or one. No helper bodies
are compiled in these units and no helper credit is added.

Checkpoint's partial type uses the observed 64-byte Basic prefix, Marker words
at +64/+68, three additional int words and a bool. SceneCamera uses the same
Basic prefix, bool at +64, three padding bytes, float words at +68/+72/+76 and
a twelve-byte integer vector at +80. These offsets agree with independent
base/vector readers. Opaque spans and padding encode observed offsets; they
do not establish complete inheritance, allocation sizes or original member names.
Unknown field labels deliberately avoid invented gameplay meanings.

Both retail selected definitions are WEAK FUNC, retained by their source
definitions. Imported helper declarations remain ordinary undefined GLOBAL
call views for the existing strict verifier, with explicit retail pins. This
does not prove original weak-preemption behavior or a combined-program ODR
claim. This/ref arguments use r0/r1 with no hidden return buffer; four-byte
word alignment and the configured soft-float ABI are assumed. No shared header
or complete class implementation is introduced.

## Completed verification

build/structs-spatial-units.json contains two separate proposed units and full
dependency pins. The ignored build/structs-spatial-verify.py harness uses current
main tools through PYTHONPATH and scopes only its own ROOT/CONFIG in process.
The first candidate for each function passed with GCC 4.4.0 and:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

retail_records, verify(retail=elf) and prepare_targets completed with exit 0.
Every original call opcode, REL relocation, canonical -4 addend and helper
fingerprint passed the existing strict validator before exact full linked
comparisons. No helper was compiled, no definition replaced and no bytes patched.

```
OK _ZN7Structs10Checkpoint4ReadER10DataStream: 46 bytes at 0x29e235 (object relocations validated; linked bytes exact)
OK _ZN7Structs11SceneCamera4ReadER10DataStream: 56 bytes at 0x29e265 (object relocations validated; linked bytes exact)
```

Actual complete raw symbol-span hashes:

| Unit | Size | Raw symbol-span SHA-256 |
|---|---:|---|
| structs-checkpoint | 46 | 1ab27407a81586eec4dae99b090d712c536ffb66543ee641ba2a900f1a50957f |
| structs-scene-camera | 56 | 4f61a463186a512de8ea5f1fba28352b3ef7aec372aa59e494e53a8ada6f777e |

The full linked hashes equal the retail hashes in the first table. Raw symbol
bytes, Checkpoint then SceneCamera, are:

```
70b50d1c041cfff7feff281cfff7feffa064281cfff7feffe064281cfff7feff2065281cfff7feff5423e05470bd
70b50c1c051cfff7feff201cfff7feff4023e854201cfff7feff6864201cfff7feffa864201cfff7feffe864281c5030211cfff7feff70bd
```

Full exact linked symbol bytes in the same order:

```
70b50d1c041cfff7c1fc281ccbf010faa064281ccbf00cfae064281ccbf008fa2065281ccbf070fb5423e05470bd
70b50c1c051cfff773fc201ccbf064fb4023e854201ccbf013fa6864201ccbf00ffaa864201ccbf00bfae864281c5030211cfff739fc70bd
```

Actual config/evidence are build/structs-spatial/config.json and evidence.json.
Independent retail reference slices are in target/UNIT.o. Objdiff reports compare
each reference against base/UNIT.o and base/UNIT.elf; files are
build/structs-spatial/UNIT-objdiff-object.json and UNIT-objdiff-linked.json.
Objdiff-cli 3.8.1 reports Checkpoint raw 98.611115% / linked 100.0%, and
SceneCamera raw 98.63636% / linked 100.0%.
Raw bodies retain unresolved calls and are not claimed retail-byte exact. The
one-shot linked comparisons are diagnostic; project-mode parser compatibility
is separate. Similarity alone earns no credit. A two-byte Checkpoint section
alignment tail is outside its 46-byte symbol and is not counted.
Recovered Cygwin fork warnings did not prevent terminal success. All toolchain
processes ended, and the compiler gate was released to the next worker.
No shared tools, headers, configuration, commits or Ghidra entries changed.

## Coordinator integration

The coordinator refreshed live MCP context and independently reran the complete
pinned-retail record and rebuild. Checkpoint, SceneCamera, Peek2, Peek4 and
Weapon reproduce all 392 selected bytes while preserving the previous 97 game
matches. Coverage is 102 of 8,045 functions and 2,336 of 918,742 code bytes.
Data, dependencies, padding and complete units earn zero additional credit.
All five functions pass the full project objdiff report at 100%; the record
readers use original linked images and the peeks use the raw object.
Confirmed comments were appended through MCP and read back without replacing
existing comments or installing speculative shared types/signatures.
Independent reviews validated selected bytes, canonical calls, dependencies,
source provenance and ABI limitations. Vehicle remains uncompiled research.
