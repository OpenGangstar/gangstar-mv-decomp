# Structs weapon reader and vehicle context research

Weapon is independently verified: its complete 182-byte linked body matches
retail. Vehicle remains uncompiled research with zero code/data credit because
its filename/GOT-relative context is outside the existing selected-call profile.
Coordinator review and integration remain separate.

## Reference and complete actual context

Both sources adapt WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/world/GameObjectManager.cpp and ObjectData.h. The MIT notice is retained
in src/game/rendering/WCH-LICENSE.txt. WCH's matched unique same-symbol leads
are Weapon at Thumb 0x315485, 124 bytes, and Vehicle at 0x315165, 496 bytes.
Miami's actual layouts and serialization differ; WCH field names are not copied
as established gameplay meanings.

Before reconstruction, actual Ghidra MCP at 127.0.0.1:8084 supplied metadata,
complete memory extents, disassembly/decompilation, incoming refs, callers/callees
and outgoing refs for every listed instruction. build/structs-entity-mcp.json
retains those results. Fresh related Basic, ReadInt, ReadFloat, ReadBoolean,
ReadAndAllocateString, CustomAlloc and original filename context are in
build/structs-entity-related.json. Complete ELF bytes/hashes are recorded in
build/structs-entity-elf.json. Ghidra addresses add 0x10000 to retail addresses.
No Ghidra writes were made.

| Selected symbol | Retail Thumb | Bytes | Complete retail SHA-256 |
|---|---|---:|---|
| _ZN7Structs6Weapon4ReadER10DataStream | 0x29e17d | 182 | baf74f3e987099f756ff877184d2292cdda592aa79ef420a2ab0120d4b3a8dde |
| _ZN7Structs7Vehicle4ReadER10DataStream | 0x29df79 | 464 | 66fb726e94ff66e87ef700c93e6c59b743182517ab098f8ff28ffe03bccacf1d |

## Weapon behavior and supported dependencies

The selected source is src/game/core/StructsWeapon.cpp. It calls Basic with
unchanged this, reads nine int words at +64 through +96, reads a string pointer
at +100, reads four bool bytes at +104 through +107, then reads six more int
words at +108 through +128. WCH has fewer integers and only two booleans;
Miami's actual sequence and all 21 direct calls govern the source. The entire
0x29e17c..0x29e231 span contains instructions through the final pop PC. It
saves r4/r5/r6/lr and preserves this/stream across calls. Its one identified
direct caller is GameObjectManager::LoadGameObject. There are no selected
literals, strings, GOT/global reads, conditional branches or indirect calls.

These complete helper fingerprints are independently pinned:

| Helper | Retail Thumb | Bytes | SHA-256 |
|---|---|---:|---|
| GameObjectBasic::Read | 0x29db55 | 108 | a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267 |
| DataStream::ReadInt | 0x369665 | 62 | f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809 |
| DataStream::ReadAndAllocateString | 0x3698d5 | 72 | 273e2d21c9c0cfc68d103119a448d1632362677add2483443c77642b7b6709c8 |
| DataStream::ReadBoolean | 0x36993d | 16 | 97c922b19bc5be70879bbbb13acc5f70173c2f79d9b148b6c0c4aec6df19bd0a |

No helper body is compiled, and none earns extra credit through this unit.
The partial Basic prefix occupies 64 observed bytes; unknown labels identify
offsets without inventing weapon semantics. Bool bytes and pointer/int words
follow the observed helpers and stores. The selected definition retains retail
WEAK FUNC binding; helper declarations are ordinary GLOBAL undefined call views
for the strict verifier. That does not prove original weak preemption, complete
allocation extent, class interfaces or a combined-program ODR claim.

## Weapon compiler result

The first candidate passed GCC 4.4.0 with:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The ignored build/structs-weapon-verify.py imports current main tools, scopes
only its own ROOT/CONFIG and calls retail_records, verify(retail=elf) and
prepare_targets. The proposed unit is build/structs-weapon-unit.json; actual
configuration/evidence are build/structs-weapon/config.json and evidence.json.
All 21 original REL R_ARM_THM_CALL sites passed opcode/canonical -4 addend and
dependency checks before linking. No compiled definition is replaced.

```
OK _ZN7Structs6Weapon4ReadER10DataStream: 182 bytes at 0x29e17d (object relocations validated; linked bytes exact)
```

The complete raw symbol-span SHA-256 is
4674522ae29ef16553cc5275d345adfabbf44b152aa2cb454211d671f129b076.
It contains unresolved calls and is not claimed retail-exact. The complete
linked hash equals the retail hash in the table. Raw/linked function bytes are
preserved in the actual base/structs-weapon.o and base/structs-weapon.elf files,
and complete retail bytes are retained in build/structs-entity-elf.json.
Independent references and actual objdiff reports are
build/structs-weapon/target/structs-weapon.o, objdiff-object.json and
objdiff-linked.json. One-shot linked results are diagnostic; project parser
compatibility is separate. Objdiff-cli 3.8.1 reports raw 98.5% and linked 100.0%.
No two-byte alignment tail outside the 182-byte
symbol earns credit. All compiler/assembler/linker processes ended exit 0 and
the gate was released immediately. No shared files or tools were changed.

## Vehicle capability boundary and readable research source

nonmatching/core/StructsVehicle.cpp preserves Miami's observed sequence rather
than WCH's field count. After Basic, it reads int/float fields at +64..+96,
count at +100, allocates count*4 bytes into pointer +104, then fills a signed
index loop with ReadInt values. It continues through typed int/float/string
and bool stores to the final int at +232. The source labels every field by
its actual offset, preserves the byte at +152 and three following padding
bytes, and leaves unrelated base semantics opaque. Full allocation/ownership,
error handling and original names are not established.

Vehicle has 45 listed direct callsites: Basic, stream scalar/string helpers,
and CustomAlloc. Four incoming sites come from the object loader and Boat.
Its Ghidra instruction extent is only 454 bytes; the complete 464-byte ELF
span also includes NOP `c0 46` at retail 0x29e13e and two literal words at
0x29e140/0x29e144. These omitted bytes are captured in full actual memory.

CustomAlloc is Thumb 0x281521, 72 bytes, SHA-256
93c341945f8d5299c85dfa9a5f7a7b09516b81955bf1ae2f19ea8a19d7d7bdbd.
The actual arguments are count shifted by two, an original generated-header
filename, diagnostic line 194 and allocation kind 2. The actual filename is
66-byte NUL-terminated data at retail 0x5b9218:

```
..\..\..\project_vs2008/..\sources/Generated/readstrct_Vehicles.h
```

Its SHA-256 is 233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632.
The literal words are 0x003d5bae and 0xfff45690. The add-PC anchor is
0x29dfda: adding the first reaches GOT origin 0x673b88; adding the second
reaches filename 0x5b9218 modulo 2^32. Actual consumers load literal one into r6 and
literal two into r1, add PC to r6 at 0x29dfd6, form r1=r6+r1, and call the
allocator at 0x29dfe0. These facts were shared read-only with the strict
literal-context profile investigator.

An initial research note mistakenly reused SpawnPoint's nearby 76-byte filename
at 0x5b91cc. Independent review caught the address arithmetic difference of 76.
Fresh retail and actual MCP reads at Ghidra 0x5c9218 confirmed the distinct
Vehicles header above; build/structs-entity-vehicle-filename.json preserves that
readback. The uncompiled source and proposal use the corrected 66-byte pin.
No compiled result or matching credit relied on the mistaken candidate context.

A compiler object would be expected to need GOTPC and GOTOFF32 roles like
the separately observed SpawnPoint probe. For this exact observed layout,
predicted GOTPC addend is 456-98=358 and GOTOFF addend is zero. Those are
predictions, not Vehicle object observations: no Vehicle compiler or linker
has run. The constructor-only GOT profile does not authorize Vehicle or its
local string relocation. A future extension must pin complete filename bytes,
normal placement, full context and exact relocation consumers before full
linked-byte comparison. No filler, absolute-call cast, pool patch or partial
slot shortcut is proposed. Vehicle code, data and context remain zero credit.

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

## Subsequent bounded Vehicle object and link research

After the initial source preparation above, one ordinary GCC 4.4.0 object probe
compiled the unchanged candidate successfully. All 276 bytes outside relocation
sites equal retail, and the weak selected extent is exactly 464 bytes. Actual
roles are 45 canonical Thumb calls, GOTPC25 at +456 with addend 358 and GOTOFF24
at +460 with addend 0. Object SHA-256 is
c750392985f5171cf877d8ef16035d944befd4ea6f126bc37d17f134417115f6.
The raw selected-symbol hash is
0075a060e81fcb352d69c215ec8aa1203d701a2111bf078064fd60a46727eddb.

The input pool is 68 bytes: the 66-byte Vehicles-header string followed by two
compiler zero-padding bytes. Its full hash is
f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c.
Independent retail reads confirm the same 68-byte span with no effective
relocation or overlapping named object. The next string starts at 0x5b925c.

One isolated normal link of the unchanged object and entire 68-byte pool
reproduced all 464 selected bytes and full GOT/PLT/import/global context.
GNU ld retained the 68-byte output pool at 0x5b9218, discarded `.LC0` normally
and retained the anonymous section symbol. The linked ELF hash is
f734b0e82bb2064f4152d644f8eaf6a37835e1f27551aa6249ea58fc9efbaf01.
All inputs remained unchanged; actual commands and internal Cygwin retries
are preserved under the worker's ignored build/vehicle-probe/ directory.

This is research evidence only. Vehicle has no registered production profile,
active verification unit, recorded game match or code/data credit. Its
68-byte pool and 66-byte string must not inherit SpawnPoint's 76-byte profile.
The preceding uncompiled-status statements describe the initial preparation
stage; these later measured results supersede those predictions.

## Later registered Vehicle verification

The unchanged readable body has now progressed to the separate production
`miami_vehicle_local_string_v1` path. Its 47 object roles, six helper pins,
68-byte compiler pool with independent 66+2 partition, complete linked body,
full GOT/PLT context and canonical map/provenance must all pass. Only that
registered result adds 464 game-code bytes. Earlier probe and diagnostic
statements above describe the preserved research stage. See
[current Vehicle evidence](Structs-Vehicle-local-string.md) for the full
proof and zero-data/context-credit boundaries.
