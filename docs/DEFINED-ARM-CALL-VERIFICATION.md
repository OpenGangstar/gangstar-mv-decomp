# Defined ARM call context and Vehicle::setSpeed research

The isolated prerequisite implementation is in own `tools/thumb_calls.py`
and `tests/test_arm_code.py`. It grants zero game, data and complete-unit
credit. Coordinator build wiring and review are separate. Vehicle::setSpeed
has not been reconstructed or compiled: it also needs a separately reviewed
GOT/NOBITS profile. No Vehicle source was changed.

## Fresh Vehicle evidence and feasibility

The selected game/vehicles function is `_ZN7Vehicle8setSpeedEv`, Thumb
`0x347989`, 980 bytes, SHA-256
`a1f4643d7ed92bd3379d7d5895ea584b9bd492768171ad1a974255b794b8c6bb`,
in the SHA-pinned Miami library. The pinned clean WCH
checkout at `69988911f45f44aa0abe5305ed57be7161e1d984` marks the same function
matched game code in Vehicle.cpp: its body is 872 bytes. WCH's ordinary source,
`config/matches/vehicle-cleanup.json` and `docs/matches/vehicle-set-speed.md`
provide the algorithm/flags lead, including its two documented branch hints.
Those hints are not independently established for Miami.

Actual read-only Ghidra MCP captures are in ignored
`build/vehicle-set-speed/mcp.json` and `mcp-related.json`; their drivers retain
every reported instruction's outgoing references and full ELF-sized memory
reads. The 980-byte memory equals the independent original ELF bytes. Related
captures include getSpawnInitialSpeed (20), vector normalize (116), the ARM
conversion helper (84), and all four full direct callers: SpawnZone::spawn
(908), ObjectSetPath::setup (160), SpawnPoint::spawn (468), and startChase (122).

Ghidra's setSpeed body is incomplete: its existing nonreturn annotation on
`__aeabi_fsub` suppresses later flow. It reports only 542 bytes/256
instructions and 16 calls. No flow or prototype change was made here, and
no repaired-flow claim follows. See `GHIDRA-SOFT-FLOAT.md` for the existing
prototype-versus-flow limitation.

Original ELF `$t/$d` mappings independently establish code ranges
`0x347988..0x347c24` and `0x347c3c..0x347d54`, plus 24- and 8-byte literal
pools. Full Capstone decoding accounts for all 948 code bytes as 431
instructions and 46 calls: 43 direct and three computed virtual calls.
`full-elf-disassembly.json`, `dependency-context.json` and the reproducible
`inspect_context.py` retain this evidence. It supplements the incomplete
Ghidra function body rather than silently accepting it as complete.
Fresh `mcp-supplement.json` queries outgoing references at all 175 additional
decoded instruction addresses, plus actual memory/incoming references for
seven PLT entries, all three GOT slots and NOBITS globals, the Vehicle vtable
and both observed virtual target methods. Ghidra's loader-relocated data
pointers remain distinct from original ELF values. Missing references in
unanalysed flow are preserved as such; they are not interpreted as no calls.

Seven actual ARM PLT imports are independently decoded and tied to their
JUMP_SLOT identities by the existing validator: uidiv, idivmod, i2f, fsub,
fmul, fadd and fdiv. The other direct targets are getSpawnInitialSpeed,
`glitch::core::vector3d<float>::normalize`, and the defined ARM conversion
helper. The framework/runtime callees are borrowed context and earn no game
credit. Vtable `_ZTV7Vehicle` at `0x64fe30`, size 424, has actual primary slots
`+0x5c` → LevelObject::GetPosition (`0x29fb11`, 14 bytes) and `+0x68` →
LevelObject::GetFront (`0x29f835`, 38 bytes), with original RELATIVE identities.
The call sites pass a 12-byte result destination in r0 and this in r1. This
proves observed dispatch slices, not a complete Vehicle hierarchy.

Miami differs materially from the WCH body: an early gate byte is at 1019,
speed initialization calls getSpawnInitialSpeed, the observed velocity path
uses one collision body, and heightmap geometry uses packed short positions
and index tables. WCH accesses mesh objects instead. These differences need
their own readable partial views; copying WCH's full class/layout is unsound.

## Separate GOT/NOBITS prerequisite

All eight literal words and their consumers are retained in the diagnosis.
The GOT origin is `0x673b88`; the three named pointer contexts are:

| Global | Storage | GOT slot |
| --- | --- | --- |
| PhysicAttributes::s_neighborsWrongWay | `0xaa19bc`, 4 bytes | `0x675b10` |
| PhysicAttributes::s_heightmapPosition | `0xaa19d0`, 4 bytes | `0x676094` |
| PhysicAttributes::s_heightmapIndex | `0xaa19cc`, 4 bytes | `0x67604c` |

Each is GLOBAL OBJECT/default, actual `.bss` SHT_NOBITS/flags3, with no
effective relocation in its four-byte span. PT_LOAD index2 covers each in
its zero-fill tail, beyond file-backed bytes; the raw program-header hash is
`ddb9a2fc4f7bb2883a1c1274b0fa06932add1702b45cf9e206da95697ea60e81`.
This is initial loader metadata, not evidence for runtime array contents.

The current generator correctly rejects `symbol_bytes` for these unbacked
spans. A future closed profile must describe NOBITS identity, section/loader
coverage and GOT slot/relocation roles explicitly. Do not fabricate a retail
payload hash for four zero bytes or copy storage into the link. The full
GOT/PLT/import/global proof and normal linker generation remain necessary.
The compiler's exact GOT relocation roles are still unmeasured: decoded
retail literals alone do not establish original object addends. No existing
constructor/Spawn/Vehicle-reader profile is broadened by this research.

## Closed defined-ARM profile

The first registered dependency is the real AEABI float-to-uint32 helper:

```text
name: __aeabi_f2uiz (same original entry also named __fixunssfsi)
address: 0x376e2c, ARM state, word aligned
size: 84
sha256: 1bfbab489e0e7b2166376f736f04f891a50f7bf04191cfb8731e5294b752d66f
```

Both original names are GLOBAL FUNC/default in `.text`, sharing the same
complete span and single original `$a` mapping. No effective relocation
touches it. Actual memory/instructions were freshly obtained through MCP.
The closed ABI view is AEABI float bits in r0, uint32 result in r0; the helper
implementation is never generated by this feature.

The new optional binding discriminator is:

```json
{
  "address": "0x376e2c",
  "size": 84,
  "sha256": "1bfbab489e0e7b2166376f736f04f891a50f7bf04191cfb8731e5294b752d66f",
  "arm_code": "aeabi_f2uiz_v1"
}
```

Only the two exact registered names and fixed pins are accepted. This tag is
exclusive with `plt_got`. Existing three-field Thumb and four-field ARM PLT
schemas/behavior remain unchanged. A closed first profile deliberately
prevents arbitrary even addresses from becoming trusted ARM implementations.
Future ARM helpers need separately reviewed registry entries/ABI evidence;
they can reuse validation and interworking logic instead of weakening the
first profile into a generic user-declared mode.

Retail validation proves real defined code, state, metadata, file-backed
extent, exact hash, both original alias identities, ARM mapping and no
relocation/allocated-section overlap. Object validation requires ARM EABI5
ET_REL, a unique GLOBAL UND/default import with zero value/size, and only
selected canonical REL10 calls to the ARM dependency. The existing canonical
Thumb BL `-4` checks remain in use. Compiled helper definitions, NONE/data
references to this tagged dependency and ambiguous imports reject.

The ordinary declaration generator emits only `.global`, `.type %function`
and `.set` of the even ARM address. It emits no implementation or storage.
The new path requires metadata assembly with `-meabi=5` and normal GNU ld;
coordinator build wiring must apply this only when the new tag is present.
Recorded linked-code evidence retains the exact discriminator/pins, and
retail-free replay checks that identity through the existing record equality
path. Live record independently rereads actual retail code.

`validate_linked_arm_calls(original, symbols, entries, linked)` first rechecks
all original named relocation roles, then proves every final call is a direct
Thumb BLX into the exact word-aligned ARM entry. It requires EABI5 output,
unique zero-byte ABS FUNC binding metadata, no allocated dependency storage,
and no effective relocation left on the selected body. BL, odd/unpredictable
BLX encoding, shifted targets or veneers reject. Complete selected-body retail
comparison is still a separate mandatory build check. The hook changes no
bytes and returns per-original-name call-site evidence, not match credit.

For Thumb BLX, the consumer is `Align(call_address+4,4)`. The actual setSpeed
site `0x347bee` uses PC `0x347bf0`; using the unaligned `0x347bf2` is wrong by
two bytes. Both alignment cases must be tested rather than inferred from a
word-aligned call site.

## Bounded ordinary compiler proof and tests

Baseline `thumb_calls.py` was independently copied from current root and
confirmed byte-identical before edits, SHA
`83ef85f51a707b4b000260aa686a0b16d9d78c63e2d604299c6cd3a68c8072d7`.
Only own module, new `tests/test_arm_code.py` and this research document are
submitted; coordinator production build wiring remains separately owned.

The first ordinary fixture cast two floats. GCC/as/ld and all three direct
BLX checks succeeded, but every call happened to be at address mod4=2, so its
alignment-coverage assertion failed. That original source, objects and ELF
remain in `build/vehicle-set-speed/arm-call-fixture/`.

One bounded second fixture keeps the single-float cast and uses a second
ordinary function which converts a float then adds a supplied unsigned int.
It naturally preserves the integer across conversion and produces a call at
the other alignment. It contains no padding, assembly, barriers, volatile
access or register constraints. Normal GCC4.4/Thumb compilation, zero-byte
metadata assembled with `-meabi=5`, and GNU ld produced:

| Caller | Original REL10 offset | Final BLX site | Aligned PC | Target |
| --- | ---: | --- | --- | --- |
| castOne | 2 | `0x347b02` | `0x347b04` | `0x376e2c` |
| castTwo | 4 | `0x347b24` | `0x347b28` | `0x376e2c` |

All compiler/linker processes terminated successfully, and the gate was
explicitly released. The actual helper's real retail proof passed as well.
Second-fixture source, objects, bindings, script, linked ELF and zero-credit
result/hashes are retained in `arm-call-fixture-2/`. No Vehicle compile was
attempted. The final hardened hook was rerun read-only over those unchanged
artifacts and still proves both sites.

Ten new pure tests plus the eleven existing pure Thumb/PLT tests pass (21).
The real compiler fixture also passed. Rejections cover registry/mode/hash/
metadata/mapping/alias changes, wide relocations crossing the callee boundary,
compiled/import preemption, noncanonical BL/addend/reference roles, shifted
BLX targets/incorrect alignment, veneers, output header changes, duplicate
bindings and allocated dependency code/BSS. The feature remains a prerequisite
only: all fixture code, runtime/framework helpers, BSS/GOT/vtable context and
the unimplemented Vehicle target retain zero game/data/unit credit.


## Coordinator production integration and header correction

The coordinator wired the post-link ARM-call proof into build.verify before
any selected-function success message or credit, and kept the normal GNU ld
path. New ARM binding metadata alone uses explicit -meabi=5 and requires
zero allocated payload, no relocations and exact absolute GLOBAL FUNC
metadata. Existing Thumb/PLT schemas and assembler arguments remain unchanged.
The CI verification job explicitly runs the real ARM compiler fixture after
installing the toolchain with REQUIRE_ARM_COMPARE_FIXTURE=1.

An additional fixture exercises the production build.link_object path as
well as the initial direct GNU ld fixture. Its KEEP/--gc-sections link has
EABI5 flags 0x05000000 and entry zero; the initial link has 0x05000002 and
entry 0x347b2c. Both produce the same two direct BLX targets and selected
bytes. The prototype's linked-header check was too restrictive and rejected
the production result. The corrected linked hook accepts only these two
observed EABI5 flag variants; original retail-helper identity still requires
its exact 0x05000002 header. Other ABI versions, endian and explicit float
flag variants reject. The low 0x2 bit is legacy EF_ARM_HASENTRY, distinct
from the high-byte EABI version; see [Arm AAELF32](https://github.com/ARM-software/abi-aa/blob/main/aaelf32/aaelf32.rst)
and [Android ARM ELF definitions](https://android.googlesource.com/kernel/common/+/77a829804e5c5723bcc86a50febd4179aea39c98/arch/arm/include/asm/elf.h).

Production fixture artifacts and immutable header/hash evidence are retained
locally in build/arm-production-fixture/. The two selected call sites still
exercise both architectural PC alignment cases, without source padding or
instruction insertion. Compiler fixture errors now retain stderr; one initial
Windows fork failure was retried unchanged before this header issue was
identified and corrected.

Five production-pipeline regression tests use real ELF models and the core
validators, mocking only compiler/link IO seams. They deliberately give a
malformed linked caller a matching recorded hash: wrong Thumb state, target,
helper preemption, ABI and dependency allocation must still reject before
success. Their expected failures without the hook were observed before
integration, and all five pass with the hook. A full recorded-byte hash is
therefore not substituted for named direct-call/state proof.

Current support is deliberately limited to default isolated caller links.
Existing GOT profiles do not admit a defined-ARM dependency. Future Vehicle
GOT metadata uses full-size absolute function declarations, rather than the
zero-size default binding declarations, and requires its own reviewed caller
profile and proof. No Vehicle code, BSS context or runtime helper receives
credit from this prerequisite.
