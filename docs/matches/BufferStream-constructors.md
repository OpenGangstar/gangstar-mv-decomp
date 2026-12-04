# BufferStream four-argument constructors

Both strong Thumb constructor entries at `0x369469` and `0x3694d1`
have distinct 104-byte extents. They call the original Stream C2 base
constructor at `0x36a029` and four-argument BufferStream Open at
`0x36938d`. Before Open they install the primary address point
`0x651558`, clear data, capacity and position, and set ownership true.
The constructor forwards the fifth ABI argument, the ownership bool,
in the outgoing stack slot. The selected bodies use the observed
Stream open bool at +4 and BufferStream inline storage at +5.

The isolated C++ source follows the matched WCH four-argument body at
`src/game/persistence/BufferStream.cpp:150`, WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, Git blob
`93a0d90ee524493dea2026a3aafb1a03c84a4b44`. Its local ARM C++ ABI
declarations follow WCH BufferStream.h and Stream.h with Miami-specific
lifecycle evidence. WCH aliases the two 108-byte constructor names.
Miami uses separate constructor definitions from one C++ body.
The full declaration set and cross-unit C++ type identity
remain provisional. The full [WCH notice](../../src/game/rendering/WCH-LICENSE.txt)
licenses the repository contributions and preserves its carve-out for
the proprietary game and assets.

The private GCC 4.4.0 run produced a 1,612-byte original ET_REL
container, SHA-256 `19677fa1836fd7a75b5330ac66924a1665fc662e9b20d03ceedd7b3d638e6bb9`.
Both bodies share one object-body digest and have separate 104-byte
sections and storage. In each span the two THM_CALL relocations use
implicit addend −4. GOTPC uses +54 and the GOT_BREL addend is zero.
Every byte outside those four words matched retail before linking.
The full extent has 86 Ghidra-recovered instruction bytes, a two-byte
alignment NOP and 16 bytes of compiler-owned pool. GCC returned zero
after reporting an internal Cygwin fork retry in its captured stderr.

The first link matched both bodies, the selected vtable and the complete
PLT, but seven adjacent GOT slot swaps failed the context proof. The
verified second link used the same original object, both seed objects,
both metadata objects and seven NDK dependency DSOs. Globbing only the
three context file selectors deferred opening those symbol tables to the
ordinary ordered linker inputs. The GNU 2.19 hash-chain model reproduced
the wrong first order and predicted all 3,194 correct global GOT slots.
No object bytes were changed.

The second ordinary link reproduces all 208 selected bytes, exact
two-section object ownership in the link map, full 14,000-byte GOT and
3,656-byte PLT, and the 44-byte file-backed table. All nine vtable
R_ARM_RELATIVE entries, all 3,497 canonical GOT relocation identities
and all 310 imported symbol identities agree with retail. Named GOT
slot `0x674dc4` holds the table object at `0x651550`. The authentic
linked table comes from symbolic function references with genuine ARM
relocations. Separate PT_LOAD checks establish complete file coverage
and matching section/segment offsets.

| Artifact | SHA-256 |
| --- | --- |
| C1 original-address bytes | `0f768fd98232fca26fc6df61586df32c5fff5a48a65efbcb6b56af5900064f69` |
| C2 original-address bytes | `018cda760012eaeeab61fbf6838d499da71f9e8c74fe45795196d58f00a56e53` |
| File-backed vtable | `ec1aa90a7cdc97c6e1d3ce38e1fbff1a8a484658016641f4c02ef74c3ef66494` |
| Original normal link | `4aacec06f33897bce8ab85c257e8c71f81c600556554858b48266f3b28790bb4` |
| Private source SHA-256 | `df021c42abb86f9c144f4cb6b566b17a1cc31c27f6193bf81e4b8d55b3f58d51` |
| Independent normal audit | `4fe337a91fe8d0bda959c8c08cf0a9bd2b8f6dd5d05be47cf857036ceefa8bc6` |

Objdiff on the untouched original object exited 1 on unsupported ARM
implicit relocation 25, with no raw score. The genuine CLI linked view
scored both constructors 100% on both sides. Each view preserved the
full verified linked and retail bytes. Code credit is limited to the
two selected bodies after production recording and replay. The table,
dependency helpers, GOT and PLT, harness and diagnostic views earn zero
data or game code credit.

## Local 145-unit production checkpoint

The earlier production conditions describe the private proof checkpoint. The first private GOT-order failure and its corrected second link remain part of the research record.

The full retail record and rebuild verified the two 104-byte constructor extents
at their original addresses.
The installed retail-free replay reproduced this unit's compiler object,
normal linked ELF and diagnostic view. Its production linked ELF has
SHA-256 `4aacec06f33897bce8ab85c257e8c71f81c600556554858b48266f3b28790bb4`.

The production raw objdiff exited 1 on ARM implicit relocation 25 and
left the score `null`. The corresponding production linked report
scored 100% on both sides for every selected extent in this unit.
Its SHA-256 is `29bca35095a4a3f30a2b5196ff7068ef1025d956c24f77fec0cb6e1d1c2f3211`.

Local database credit for this unit is 208 game-code bytes.
The existing partial-layout qualifications still apply. The file-backed vtable, dependencies, harness and diagnostic views earn zero additional data or dependency credit. The [batch checkpoint](../MATCHES.md#reviewed-contexts-local-production-checkpoint)
records the common receipt hashes and outstanding publication gates.
