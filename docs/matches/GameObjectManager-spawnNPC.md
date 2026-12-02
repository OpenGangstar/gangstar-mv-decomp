# GameObjectManager NPC metatype selection research

Status: complete286-byte selected function verified through canonical
original relocations and exact normal linked retail bytes. No helper,
data, metadata, alignment or complete-unit credit.

Reserved `_ZN17GameObjectManager8spawnNPCEiii` is pending game/world,
GLOBAL/default Thumb0x29ee7d/286, original SHA256
1315a52f7b62faef3276a8bb0662a873203ee7877c17419478d112546941826e.
Fresh actual MCP captures every286 bytes/137 instructions and every outgoing
instruction reference, all six call sites and actual caller/xref context.
The full memory equals the pinned original ELF. No literal, selected global/
GOT access, computed call or touching relocation exists in this selected body.

Pinned WCH commit69988911f45f44aa0abe5305ed57be7161e1d984 provides matched
GameObjectManager.cpp:41-75,284 bytes. The exact source/header/config blobs
were independently checked against the working reference and hashed in
build/gom-spawn-npc/wch-source-pins.json. Its MIT notice is retained in
src/game/world/WCH-LICENSE.txt. WCH's GCC4.2.1/xscale setup is a lead;
initial Miami flags use the established GCC4.4.0/O2/Thumb/PIC/xscale baseline.
Cached instruction similarity0.369004 is not presented as byte equivalence.
Algorithmic source reuse and close sizes do not imply matching compilation.

## Actual selection behavior

Arguments arrive as this r0, signed metatype r1, variant r2 and chance r3.
If metatype is anything except-1, the method calls SpawnGameObject directly
without consuming random values. For metatype-1, variant-1 is replaced by
lrand48()%2, chance-1 by lrand48()%100, then a further lrand48()%100 supplies
roll. Remainder is signed first; roll is interpreted unsigned for all bucket
bounds. Neither arbitrary negative variant/chance nor an out-of-domain roll
is normalized beyond these explicit sentinel checks.

The exact Miami table is:

| Variant/chance | Unsigned roll intervals inclusive | Metatypes in order |
| --- | --- | --- |
| variant0, chance<=70 |0..29,30..39,40..49,50..59,60..69,70..99 |165,233,234,235,236,252 |
| variant0, chance>70 |0..14,15..32,33..43,44..54,55..65,66..76,77..87,88..99 |104,105,101,102,103,109,110,111 |
| variant nonzero, chance<=70 |roll not used for selection, random advance retained |166 |
| variant nonzero, chance>70 |0..34,35..69,70..84,85..99 |107,108,152,153 |

These values differ materially from WCH. They are numeric observed metatypes;
no unsupported gender/class semantic names are assigned. Source range tests
use unsigned subtraction and inclusive limits as the actual BLS/BHI branches
do. A roll outside all intervals leaves metatype-1; the final branch is not
replaced by an unconditional last-bucket assignment. Signed chance<=70
includes values below zero other than the normalized-1 sentinel. Any variant
except exactly0 enters the nonzero case after optional-1 normalization.

The modulo2 lowering is independently observed: extract sign with logical
right shift31, add it before mask1, then subtract sign. This is signed
remainder, not an unconditional bitwise-and. The two modulo100 call sites
use __aeabi_idivmod with denominator100 and consume remainder r1. There is
no division by zero or negative denominator. No assumption about random
range is used to erase these original signed semantics; no clamps are added.

## Dependencies and return ABI

Three original lrand48 call sites use ARM PLT27f1c8/12, SHA256
9861f4e1e4d77761e741a56d8a7e873d9057aa98fd41bce8a6f201c6be6e22a8,
GOT674038. Two idivmod sites use ARM PLT27ed30/12, SHA256
0b3c774124b825a140a906d763e0d73f344a4cec17f666d130316e1295ffcf81,
GOT673eb0. Both complete stubs, their GOT memory and references were freshly
captured; existing strict production decoder/import JUMP_SLOT checks pass.
The ordinary C lrand48 declaration returns signed ARM32 long in r0 and has
no arguments, consistent with pinned source and actual use of sign bit31.
No host-long size or phantom Ghidra helper argument is imported into source.

The direct real helper `_ZN17GameObjectManager15SpawnGameObjectEi` is
GLOBAL/default Thumb29ee51/42, SHA256
fc476feb4b524567f041d94ff37f9954b2e88d32780895ba1fe88f070cfa9578.
Fresh full helper context shows an unadjusted LevelObject pointer returned
in r0. Selected code returns that r0 unchanged, and the complete140-byte
spawnNPC vector overload actually consumes it as an object pointer after
its direct call. The related180-byte spawnNPCInVehicle overload is captured
as additional usage context, not falsely labeled a second direct caller.
Ghidra's selected-function void return is contradicted by these actual
instructions/dataflow; the source uses the WCH NPC* semantic signature.

Opaque NPC/LevelObject declarations and an ordinary pointer reinterpretation
express that unadjusted return without inventing complete inheritance or
class allocations. The manager view declares only the two called methods;
no fields, virtual calls, class vtable, object instance, metadata body or
whole-header/ODR claim is needed by this method. No absolute function-pointer
cast, replacement helper, random implementation or selected GOT profile is
introduced. All three borrowed runtime/game helpers earn zero credit.

Own source is src/game/world/GameObjectManagerSpawnNPC.cpp. Fresh selected,
related and GOT MCP captures plus read-only drivers, exact retail proof,
reference pins, inactive proposed-units.json and bounded verification runner
are in build/gom-spawn-npc. The first candidate compiled/linked successfully under the
coordinator's explicit serialized gate; all processes are terminal. Current preparation changes no root
configuration, existing source or completed Trail/HUD artifacts.


## First-candidate terminal proof

```text
OK _ZN17GameObjectManager8spawnNPCEiii: 286 bytes at 0x29ee7d (object relocations validated; linked bytes exact)
```

No source or flag iteration or environment retry occurred. All six original
REL10 Thumb calls have canonicalfff7feff/addend-4 and the exact three pinned
undefined helper identities. Current production object checks accept those
roles and normal GNU ld resolves them. Every complete linked286 bytes equal
the pinned original retail hash above; no dynamic relocation remains on the
selected function. Raw object bytes retain unresolved call fields, so raw
symbol434470621992801b480fcd2754417739dd54331c2ff2472b82a85228db388974
is explicitly not equal to retail. Real objdiff3.8.1 reports97.77372% raw
and100% linked against independently generated original reference objects.

Source canonical LF SHA256b80db72934e343d11f0ca322f4e67454e4362d2874a6577ad10a4a64161d0e02;
whole original objectc98cc463156ec309fe5e080045c0a80dcf7c4cdf6635fe034c4ef21c89dc3f24;
whole normal linked ELF4459a28969b098248b7be8182deca72469ebfc1a61f198e03c198587c7cfe661.
Only this GLOBAL286-byte method is a sized definition; only its288-byte
text section is allocated, containing naturalc046 alignment after the
symbol. Those two bytes earn no credit. No class vtable, RTTI, member data,
helper, extra function or BSS storage is emitted. Absolute linker binding
metadata has no allocated payload. The partial return-pointee/manager view
limits remain even after selected-byte equality.

Actual compiler object, normal ELF, target reference, source snapshot,
records.json, proposed-units.json, comparison.json, complete-object-proof.json,
source-hashes.json, terminal.json and both actual objdiff reports live in
build/gom-spawn-npc/candidate-1. The retained candidate-1.log contains the
exact successful output. The compiler gate was explicitly released as soon
as gcc/as/ld/objdiff were terminal. Root integration and project-wide gates
are separate; no root configuration was changed here.


Coordinator gates: full retail record and rebuild pass at 143/8,045 game
functions, 8,364/918,742 code bytes and zero game-data bytes. All 329 tests
pass with required ARM comparison fixtures. Independent integration review
confirms all 81 earlier unit settings/evidence, 148 earlier database rows and
four context files are preserved. Clean-clone and CI publication gates are
reported separately when completed. Confirmed facts were appended through
live Ghidra MCP and read back.
