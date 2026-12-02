# GameObjectManager spawn primitive research

Status: selected42-byte function verified by original canonical call
relocation validation and exact normal linked retail bytes. Helper, data,
metadata, padding and complete-unit credit remain zero.

Selected game/world `_ZN17GameObjectManager15SpawnGameObjectEi`
is GLOBAL/default Thumb0x29ee51/42, SHA256
fc476feb4b524567f041d94ff37f9954b2e88d32780895ba1fe88f070cfa9578.
Fresh actual MCP captures the entire42 original bytes/17 instructions,
every outgoing reference, all four callees and all three direct callers.
Memory equals the pinned ELF. There are no selected literals, global/GOT
accesses, virtual calls or effective relocations. Code size alone was not
used as body-equivalence evidence.

Pinned WCH GameObjectManager.cpp:414-420 is a matched42-byte algorithm
reference at69988911f45f44aa0abe5305ed57be7161e1d984. Exact source/header,
LevelObject header and per-unit config blobs were checked and hashed in
build/gom-spawn-game-object/wch-source-pins.json. The MIT license remains
src/game/world/WCH-LICENSE.txt. Whole WCH translation-unit startup/global
storage and class layouts are not imported. Verified per-unit Miami settings are GCC 4.4.0/O2/Thumb/ARMv5TE/PIC/xscale,
established by the actual byte comparison below.

The method creates an object using this/r1-metatype, obtains its frame-action
list selector, registers the object through Add(this,object,list), deletes
the pointer at object+28 if non-null, clears that pointer and returns the
same object in r0. No object-null guard, alternative allocation, metadata
or ownership policy is invented. WCH reads raw unknown40, whereas Miami
calls the independently captured const getFrameActions helper. That actual
18-byte helper masks the low two bits of a16-bit field at40 and maps3 to
all-one bits. Source uses an integer-word return passed to the real Add(int)
ABI; the exact original typedef is not recovered from Ghidra's uint label.

The four independently pinned actual Thumb bindings are:

| Real callee | Address/size | Original body SHA256 |
| --- | --- | --- |
| CreateGameObjectFromMetatype(int) |29edb1/160 |fa3e78aee0dbb958f5b245b392c94f09969e6fc8bc5aef5a1eab092d4f05b6ad |
| LevelObject::getFrameActions() const |29f589/18 |c414d7056a34bbeb37e907f82a26a493545b9718b74209654e16557770e8060f |
| GameObjectManager::Add(LevelObject*,int) |29da91/56 |ff7a6a1407e2dc8b18b87b354709bd31057d248308a8c796a4eac799282d190d |
| operator delete[](void*) |281419/10 |89b2ad1d28db994cb61a4a7f32841a630e292940e3114eeab369e38b115be339 |

Fresh full helper bodies, call context and original memory are retained.
The deletion wrapper delegates to CustomFree(pointer,0); no local free
implementation is provided. Existing default Thumb binding validation
accepts all four exact function pins; there is no PLT or defined-ARM caller
extension, local-string context or new GOT profile required.

All three direct callers were freshly captured completely: SpawnPoint::spawn
(int)260, spawnNPCInVehicle(Vehicle*,int)180 and the verified NPC integer
selector286. They use the returned r0 object pointer; actual Add/helper
calls have their observed implicit this and integer/pointer parameters.
The selected code makes no virtual call, so it does not consume or require
a reconstructed vtable prefix. It also never inspects the manager layout.

The source's field+28 access is an ordinary reference view of the observed
pointer slot. It expresses deletion as a trivial byte-array delete, matching
WCH's char* lead and the actual single _ZdaPv call with no element destructors.
The field's contents, allocation source, complete pointee type and full
LevelObject inheritance/extent remain unproved. No phantom padding members,
absolute function-pointer casts, helper bodies or interface objects are used.
The two class declarations intentionally expose only called methods; they
are not complete allocation-ready/ODR-safe shared headers.

The NPC selector's existing borrowed42-byte binding remains unchanged. This
new isolated unit would credit this distinct42-byte function only after full
verification; no borrowed code is counted again within the earlier286-byte
NPC unit. Every other helper and class/global context still earns zero.

## Excluded related GOT callers

The fresh related180-byte method is spawnNPCInVehicle(Vehicle*,int), not a
method named spawnVehicle. Its WCH counterpart has an additional integer
argument. The selected Miami180 body consumes LevelObject::s_type through
GOTPC/GOT32, so ordinary default caller verification cannot accept it.
AnimationManager singleton access occurs in a separate borrowed helper;
it is not asserted as a second selected-body global. The vector-position
NPC overload140 also has independent type/layout/ABI requirements. Neither
related method is registered as a production profile or receives credit.
This note preserves feasibility context, not a fresh reconstruction claim.

Own source is src/game/world/GameObjectManagerSpawnGameObject.cpp. All fresh
MCP selected/related captures and drivers, original proof/pins, inactive
proposed-units.json and bounded verify_candidate.py are under
build/gom-spawn-game-object. The first candidate compiled and linked successfully. The completed NPC286
and all Trail research artifacts are immutable. The serialized compiler gate was released after all tools became terminal.


## First-candidate terminal proof

```text
OK _ZN17GameObjectManager15SpawnGameObjectEi: 42 bytes at 0x29ee51 (object relocations validated; linked bytes exact)
```

The first ordinary candidate completed exit0, without source/flag iterations
or environment retries. Four original REL10 sites at4/10/20/30 have canonical
fff7feff/addend-4 and the exact four undefined callee names above. Current
production validates every role before a normal GNU ld link. Complete
linked42-byte SHA256 equals retailfc476feb...9578; no selected relocation
remains. The original raw symbol retains unresolved calls and has SHA256
15fee1979c5efa501c0cdc6cc1323607bed21887952fa002263b4416dc0e8c1c.
Real objdiff3.8.1 reports98.82353% raw and100% linked; raw equality is not
claimed or credited.

Canonical LF source SHA25689b82e12152c79b3d261f686cec5f83f493787a019a83845fb452a259b2d620d;
whole original objectc4b9b7194c989c8a57aab46a407d95147d7d72608884a8c301b81982484c1bb3;
whole normal linked ELF52747bb9543a2cd948b0b0ec113a8da379249debd6709fc089354cc1d123e30d.
Only this GLOBAL42-byte method is a sized object definition, and only its
44-byte text section is nonempty allocated. Naturalc046 alignment beyond
the function receives no credit. There are no generated class tables,
RTTI, helper bodies, data/BSS allocations or other function definitions.
All external typed binding metadata is zero-allocation context.

The exact source snapshot, proposed-units.json, records.json,
comparison.json, complete-object-proof.json, source-hashes.json,
terminal.json, actual objdiff-object.json/objdiff-linked.json and original
base/target artifacts are retained under
build/gom-spawn-game-object/candidate-1; candidate-1.log preserves stdout.
All gcc/as/ld/objdiff processes were terminal before gate release. Full
root integration/publication gates remain coordinator-owned. The earlier
NPC286 helper pin and its original evidence are unchanged; this is an
additional distinct42-byte function, not double counting a borrowed body.


Coordinator validation: full retail record and rebuild pass at 145/8,045
functions, 8,618/918,742 code bytes and zero game-data bytes. All 329 tests
pass with required ARM comparison fixtures. Independent integration review
confirms all 83 prior unit settings/evidence, five context files and 152
earlier database records remain unchanged. Near-source comment-only changes
and their immutable original source hashes are explicitly distinguished.
Repository, clean-clone and CI publication gates are recorded separately
when executed. Confirmed facts were appended through live MCP and read back.
