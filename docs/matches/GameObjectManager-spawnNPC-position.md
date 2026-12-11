# GameObjectManager positional NPC spawn

The private compiler object and ordinary original-address link reproduce the
140-byte Miami overload at Thumb `0x29ef9d`. The linked selected SHA-256 is
`1169fc2ba43bfcd5d82610a9bdc1e34cc29fbcb87d4bcedcb27192188f8c6abd`.

## Algorithm and ABI

Miami retains WCH's integer spawn call with chance `-1`, virtual OnSpawn, two
SetPosition calls and category counting. Miami omits WCH's extra GetHeight
call and Z assignment. The linked WCH span at Thumb `0x316385` matches all
156 WCH retail bytes, including its eight-byte pool. The source lead is
`GameObjectManager.cpp` at WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its selected SHA-256 is
`44fe5c76a89df3aabe316d9a32db9356d1bc342b38f60f54c9c18f3feb26228d`.
Preserve the WCH MIT notice and the altered Irrlicht vector notice.

SideMission::addNPC passes a pointer to the three-word implicit copy of
the by-value `glitch::core::vector3d<float>` in `r3`. The two unsigned
shorts occupy stack slots and the NPC pointer returns in `r0`. Primary
virtual offsets 68, 92 and 108 resolve to OnSpawn, GetPosition and
SetPosition in both the NPC and Character table captures. The PhysicAttributes
pointer is at object+24, and the unsigned object type is at object+36.
GetPosition constructs its separate stack result through the hidden destination
argument. The partial source declarations describe these consumed fields and
slots. Complete class sizes, hierarchy, SDK compatibility and the signatures
of uncalled virtuals remain unestablished.

## Compiler object and link

The canonical LF source retains the filename
`GameObjectManagerSpawnNPCAtPosition.cpp`. Its SHA-256 is
`ec03470855548182b7ad92defc8f8e74f2f078dfabcbd4e4e15d8d6dc315a1a3`.
The private compiler input differs from that file only by its final CRLF
terminator. Complete original-object equality after canonical source replay
is a production gate. The private GCC 4.4.0 EABI5 original object is 1,520
bytes, SHA-256
`ecb23b12cb9475766bdf24cc603f3e8b4b46955b31ffdd56e6bb7932f21ad657`.
Its sole allocated code section contains 140 bytes, including two literal
words at +132 and +136. All 120 bytes outside the five REL words equal Miami.

| Source offset | Original relocation and destination | Implicit addend |
| --- | --- | ---: |
| +38 | `R_ARM_THM_CALL`, integer spawnNPC at Thumb `0x29ee7d` | -4 |
| +84 | `R_ARM_THM_CALL`, PhysicAttributes::Init at Thumb `0x2afb25` | -4 |
| +110 | `R_ARM_THM_CALL`, AddGameObjectOfType at Thumb `0x29d8a9` | -4 |
| +132 | `R_ARM_BASE_PREL`, `_GLOBAL_OFFSET_TABLE_` | 82 |
| +136 | `R_ARM_GOT_BREL`, `LevelObject::s_type` | 0 |

The ADD-PC uses architectural PC +50. GOT origin `0x673b88` plus `0x5a4`
selects the real slot `0x67412c` with its anonymous R_ARM_RELATIVE.
The slot points to the existing 256-byte `LevelObject::s_type` in writable
file-backed .data at `0x6772f8`. The selected caller indexes the table with
an unsigned object type and loads a signed byte. A single zero-width local
`$d` row marks the table's start. It is ARM data mapping metadata. The
profile checks its exact local identity and rejects all other aliases.
The original initialized data fits entirely within one pinned RW LOAD and
contains no effective relocation. Those bytes establish the stored original
identity; setup writes the runtime table. The ordinary context emits only
typed ABS metadata for the existing storage address. No linked LOAD covers
that runtime storage, and it earns zero data credit.

The private 4,419,550-byte normal ELF SHA-256 is
`a9f7e82c2da0f5c7ef97dd13ba123e0358465202a0c80fb4084fb7c12b4000ea`.
Its complete GOT/PLT, 3,497 relocation roles, 310 imports, 3,194 named
GOT joins, seed and veneer bytes, all five LOADs and sole `spawn-npc.o`
map ownership pass. The first pure audit stopped because its dynamic table
comparison assumed the anchor's unnamed selected section retained its old
address. The corrected independent audit checks the one expected unnamed
section transition and the two exact named owner changes across both tables.
The original linker bytes and receipt remain unchanged.

## Objdiff

Actual Objdiff 3.8.1 exits with unsupported ARM implicit relocation 25 on the
compiler object. It also exits with a section-address bounds error on the
untouched normal ELF. Both attempts retain null scores. The normal ELF
contains a nonzero-based GOT section. Objdiff synthesizes a zero address
for a data section symbol, which underflows its bounds calculation.

A separate byte-preserving view created after ordinary verification retains
the Thumb mapping at zero and the data mapping at +132. Its SHA-256 is
`623b2d1accd2cb33d81f73a80c6f6951105062ce619352510e9718ed21279814`.
Compared with the stock mapped retail reference, it reports 100 percent on
both sides, covering 63 Thumb instruction or padding records and both
literal words. The report SHA-256 is
`b541d118ba7173290a1fe844e8c12de79be2435858c4f4ff591a8c6b725a4721`.
The independent actual diagnostic receipt is pinned as
`c912cf9f293e9a79e3685251d92a8f1fd0ba911da7a6a22a0ecd5d50723f1fff`.
The view supplies only diagnostic evidence. Production code verification
uses the complete original-address normal image.

## Local production verification

The 161-unit retail record and rebuild both passed. The record verified the selected 140-byte positional overload. The initialized mutable type table and the separately bound helpers earn no additional credit.
The complete 1,520-byte compiler object and 4,419,550-byte normal ELF equal their independently verified private counterparts. Their SHA-256 values are `ecb23b12cb9475766bdf24cc603f3e8b4b46955b31ffdd56e6bb7932f21ad657` and `a9f7e82c2da0f5c7ef97dd13ba123e0358465202a0c80fb4084fb7c12b4000ea`, respectively.

The record and rebuild produced the same report, SHA-256 `bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`. Retail-free replay forbade retail-file access, verified all four functions in 31 successful calls, and reproduced this unit's complete compiler object and normal ELF. The full suite passed 698 tests. Clean-clone verification and exact-commit CI remain pending. See the [world reuse checkpoint](../MATCHES.md#world-reuse-production-checkpoint) for the receipts.
