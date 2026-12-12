# Character blood puddle and pool setup

The selected Miami Thumb routines are game code.

| Routine | Thumb address | Code and literals |
| --- | --- | ---: |
| `Character::removeBloodPuddle()` | `0x30c881` | 68 bytes |
| `Character::loadBloodObjects(char const*, char const*)` | `0x310289` | 96 bytes |

The source adapts WCH `Character.cpp` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, lines 435–442 and 456–464.
The MIT notice is retained in `src/game/rendering/WCH-LICENSE.txt`.
The WCH reference and retail builds agree on each complete WCH span.
The WCH routines use different scene-node slots and a different factory
access pattern. Miami's declaration uses instance offsets `0x10`
and `0x668` and virtual slots `+0x48` and `+0x60`. They are partial
views of the measured Character fields and scene-node address point.
The factory return declaration expresses the pointer ABI observed at
the pool call. The complete class hierarchy and nominal factory return
type are uncertain.

The private GCC 4.4.0 compile produced an untouched 1,872-byte object
with SHA-256
`76a0c2354a669f20dcbc8437aae9209e7c75856d6b56aeb942fdd0c3baa27bec`.
It allocates the two selected function sections. The object proof fixes
116 bytes directly and accounts for six Thumb BL, two GOTPC and four GOT
slot relocations. The linked Thumb bodies retain the literal pools at
`+60` and `+80`, including the second routine's preceding two-byte
alignment instruction.

The ordinary 4,419,666-byte ELF has SHA-256
`e34802b043edd09e9d68a9340f1f00ef9a8d555fd07b7f1d09b769974796bb26`.
Its map assigns the two retail extents to the original compiler object.
The six direct calls resolve to three typed helpers, including the weak
Thumb `CLightFactory::getInstance()`. Slots `0x675e30`, `0x676624`
and `0x676620` refer to the existing mutable flag and two pool IDs.
The retail initializer bytes represent `1`, `-1` and `-1`.
The carrier uses typed absolute bindings for the helpers and globals.
The production proof pins the whole linked ELF, its file-backed LOADs,
the complete normalized map, the ordered dynamic table and the full
GOT/PLT relocation inventory. The independent 32-bit SysV hash traversal
confirmed all 26,632 names in the linked, stock and retail tables.

Objdiff 3.8.1 returned an observed exit 1 for implicit ARM relocation
type 25 on the untouched original. The raw attempt produced no JSON
report and has no scores. The stock reference and official byte-preserving
linked view both scored 100% for each routine on each side, with 164
selected bytes and 70 rows per side. The diagnostic report SHA-256 is
`4740347ae69b730837ead498aeb017add8cd05c31004e2d092be46baa39181c1`.
The comparison used the official selected-code view. Creating the view emitted four BFD empty-LOAD warnings. The verified
ordinary ELF remains the artifact used for matching.

This unit claims the two code spans. The existing `freeBloodObjects`
unit, global storage, call helpers, GOT, PLT and diagnostic artifacts
retain their existing ownership.
