# AnalogStick touch: context and verification prerequisites

Research only. No selected source was compiled, no object roles were
invented from predicted output, and no code/data/unit credit is claimed.
The larger target remains `AnalogStick::processTouch(long)`; the small
prerequisite below enables its context proof rather than replacing it.

## Complete target context

`_ZN11AnalogStick12processTouchEl` is GLOBAL/default-visible Thumb
`0x2b8749`,932 bytes, pending Gameloft input code. The pinned WCH comparison
at `69988911f45f44aa0abe5305ed57be7161e1d984` identifies the same-symbol
matched implementation in `src/game/input/AnalogStick.cpp`.

Actual fresh read-only MCP captured all396 instructions and892 instruction
bytes, outgoing references from every instruction, metadata/decompilation,
incoming references and the full932-byte memory. Independent original-ELF
reads agree with every instruction and all932 bytes. The final40 bytes are
ten literal words at offsets892 through928; Ghidra's892-byte body accounting
does not replace the complete ELF extent. No dynamic relocation touches
the selected code/literal span. The committed annotated listing provides a
second existing full-span disassembly source; no objdump/compiler was run.

There are53 call sites: five ordinary Thumb calls,45 ARM PLT calls, and
three indirect virtual calls. The five direct sites use three helpers:

| Helper | Thumb | Bytes |
|---|---:|---:|
| `_ZN11Application11GetInstanceEv` |0x282409|20|
| `_ZNK11Application21GetScreenScaleFactorsERfS0_` |0x2836e9|56|
| `_ZN12EventManager5raiseERK6IEvent` (three sites) |0x370ffd|110|

The nine distinct PLT identities are `__aeabi_i2f`, `__aeabi_fadd`,
`__aeabi_fdiv`, `__aeabi_f2iz`, `__aeabi_fmul`, `sqrtf`,
`__aeabi_fcmplt`, `atan2f`, and `__aeabi_fcmpgt`. Each actual12-byte entry,
decoded GOT slot, unique REL JUMP_SLOT and import identity passed the current
strict `validate_plt` helper. Exact addresses/hashes are retained locally.
Thus direct Thumb and ARM-PLT imports are already supported mechanisms;
they are not the principal infrastructure blocker.

## Actual global identities

The GOTPC load is at32 and ADD-PC at40 uses architectural PC44.
Literal892 is `0x003bb414`, giving
`0x2b8748 + 44 + 0x003bb414 = 0x673b88`.
An input REL25 addend848 would explain this consumer, but **no object has
been compiled**, so that relocation/addend remains a prediction.

| Named global | Address | Size | Storage | GOT slot / offset |
|---|---:|---:|---|---|
| `_ZN15TouchScreenBase17s_touchScreenBaseE` |0xaa9390|4|GLOBAL OBJECT, `.bss`|0x6740dc /0x554|
| `_ZN12EventManager14s_eventManagerE` |0xaab020|4|GLOBAL OBJECT, `.bss`|0x67408c /0x504|
| `_ZTV20EvLeftRightStickMove` |0x643008|20|WEAK OBJECT, `.data.rel.ro`|0x674f4c /0x13c4|
| `_ZTV11EvStickMove` |0x643038|20|WEAK OBJECT, `.data.rel.ro`|0x677164 /0x35dc|
| `_ZTV17EvUpDownStickMove` |0x643020|20|WEAK OBJECT, `.data.rel.ro`|0x6765c8 /0x2a40|

All have default visibility. Their actual GOT records are anonymous
RELATIVE relocations whose raw words point to these named identities.
Both singleton variables have no overlapping effective relocation. Their
`.bss` is SHT_NOBITS8, flags3, address0x681050, virtual size4593584,
alignment8; symbol offsets are0x428340 and0x429fd0 respectively.
They have **no file-backed four-byte body to hash**. ELF zero-fill specifies
initial storage; this does not establish the later runtime pointer value.

Each event vtable has two header words and three method pointers, with
three actual anonymous RELATIVE relocations at offsets8/12/16. They resolve
D1, D0 and `IEvent::getEventID()`; the common latter function is
`_ZNK6IEvent10getEventIDEv`, Thumb0x282365/4. Full table bytes, hashes,
metadata and normalized relocation multisets are preserved in the proof.
Ghidra's loaded function pointers carry its0x10000 image relocation bias;
original ELF values and relocation roles govern their retail identities.

## Layout and source differences: independent uncertainty

Fresh related contexts include scale-factor retrieval, all three touch
methods, EventManager::raise, TouchScreenBase's actual96-byte vtable,
Point2D<short>'s actual16-byte vtable and all three event tables.

Actual TouchScreenBase address-point slots64/68/76 resolve respectively
`getTouchPoint` (0x36766d/36), `getFirstTouchPoint` (0x367691/38), and
const `getTouchDisplacement` (0x3676dd/160). Point coordinates are signed
16-bit fields at4/6 after a vptr, not a guessed touch-ID word. Slot76
receives hidden result storage in r0, screen-this in r1 and long ID in r2;
the implementation writes an eight-byte Point2D result including its vptr.
The other two calls return point pointers in r0 with this/ID in r0/r1.
This is ordinary C++ virtual dispatch/aggregate ABI once supported by
verified interfaces; no absolute function-pointer call is needed.

The event paths construct16-byte stack objects with vptr0, event ID4 and
payload8/12, then pass their addresses to raise. Boolean payloads are bytes
at8 with ordinary alignment before the float at12; other paths use two
floats. No selected direct destructor call appears. A future ordinary
source/object probe must establish constructor inlining, lifetime and
declaration-only key-function behavior without defining/replacing the
borrowed tables or inventing destructor bodies. Placement construction in
aligned local storage is a possible source model to investigate, not yet
verified source or an accepted object recipe.

Miami retrieves screen scale factors **before** testing the enabled flag,
uses the TouchScreenBase singleton directly, scales coordinate differences,
and silently returns on an invalid touch point. WCH's diagnostic printf and
its early displacement-filter block are not present in the same Miami
shape. In the observed draw-Y expression, current-Y subtracts first-X;
this surprising operation is not corrected from presumed intent.
The retrieved displacement result is not consumed by the WCH filtering
sequence. Arithmetic/NaN behavior and conversion evaluation order still
need full readable reconstruction from actual instructions.

The existing matched WCH processTouch implementation contains deliberately
removed aggregate tests, labels and prefetch used as compiler-profile hints.
Those are not ordinary gameplay semantics and are **not proposed for reuse**.
Only genuine control flow, arithmetic, field accesses and interfaces are
source leads. WCH flags include O2/fpic/xscale/fno-strict-aliasing with
GCC4.2.1; Miami's established compiler is GCC4.4.0. Compiler identity, exact
class inheritance, original field names and complete runtime types remain
unproven separately from the tooling limitations below.

## Verification infrastructure: concrete missing support

Current generic direct-call validation can prove the existing call/import
forms. Current GOT object/linked modes are closed constructor, Spawn and
Vehicle profiles. None authorizes this five-global stack-event caller.
The external-global generator and record path hash file-backed objects;
feeding either singleton to `_read`/`symbol_bytes` as a stored body fails
correctly. Supplying hashes of synthesized zero bytes would not fix this:
it would mislabel virtual NOBITS storage as file-backed evidence.

The smallest reusable prerequisite is **strict named NOBITS global context
evidence**, independent of selected game credit. Add an explicit storage
variant while preserving old file-backed records/profile pins unchanged:

```
address, size, binding, type, visibility
storage: {
  kind: "elf_nobits", section: ".bss", section_type: 8,
  section_flags: 3, section_address, section_size, section_alignment,
  symbol_offset, initialization: "elf_zero_fill"
}
relocations: []
```

This variant has no body SHA field. Pin its named original `.symtab`
definition, complete symbol metadata, unique allocated NOBITS section and
bounded virtual extent against the already pinned ELF. Reject TLS/COPY,
undefined/absolute definitions, wrong names/kinds/visibility, overlaps and
any effective dynamic relocation over these selected four-byte singleton
extents. Join each compiled UND reference by exact name to the declared
retail definition and its actual GOT slot/RELATIVE raw value. Compiler UND
metadata and retail defined metadata have distinct roles; do not require
their binding/type encodings to be identical without actual object evidence.

Context-only linker declarations may retain the known absolute addresses
without emitting allocated singleton storage or pretending to reconstruct
runtime initialization. Prove the entire original14,000-byte GOT,
3,656-byte PLT, all3,497 normalized relocation roles,310 imports and3,194
global joins exactly as before. Borrowed BSS, vtables, seeds and metadata
continue to earn zero code/data/unit credit.

An optional minimal real-function calibration target is pending game/app
`_ZN11Application11GetInstanceEv`, Thumb0x282409/20, which simply loads
the four-byte NOBITS `gApplication` at0x6813bc through GOT slot0x67507c.
It has a matched WCH counterpart, but that counterpart is84 bytes and must
not be copied blindly. This one-global getter can exercise the new storage
identity plus closed GOTPC/GOT32 consumer proof without stack events,
virtual dispatch or floating arithmetic. It is only a suggested next
prerequisite, not a silent assignment or compiled claim.

After pure positive/negative NOBITS evidence tests, obtain an explicitly
authorized bounded ordinary object probe. Preserve every actual relocation,
implicit addend, literal mapping, compiler metadata and emitted definition;
reject unexpected definitions/tables rather than substituting them. Only
then design a separate registered Analog touch profile around the observed
five globals, event-construction recipe, helper pins and control flow.
Do not generalize an arbitrary-GOT allowlist or reuse Spawn/Vehicle pins.

Negative tests must cover wrong BSS identity/section type/extent/binding,
fabricated file-backed hashes or zero payloads, overlapping/COPY/TLS
relocations, duplicate/aliased input roles, wrong GOT raw value or global
name, preemption/import multiplicity, wrong event address points/table
relocations, hidden-result ABI, compiler-defined table replacement and
mutated output/provenance. Existing constructor/Spawn/Vehicle source,
recorded replay, matches and profile rejection behavior must remain intact.

## Evidence and stop condition

All captures are local ignored `build/analog-touch/`: fresh-mcp.json,
related-mcp.json, retail-proof.json and capture scripts. The proof includes
complete target/source pins, all five global descriptors, every import and
helper fingerprint, exact table roles, literal words, virtual slots and
the separately labelled minimal prerequisite. No selected C++ source,
production unit, profile modification, compiler or linker probe was made.
Research stops at this concrete prerequisite plan pending coordinator scope.


## Subsequent production checkpoint

The initial research-only statements above describe the earlier probe/design
stage. The coordinator subsequently registered the separate closed singleton
mode and verified its full original object/context/normal linked bytes and
map ownership. Full retail record now reaches 130 functions and 4,862 code
bytes, including only the singleton's twenty selected code bytes. NOBITS
data and larger AnalogStick/Vehicle/StringManager targets remain uncredited.
See [production evidence](matches/Application-singleton.md) for the registered
proof and remaining runtime/ABI limits. Full rebuild and publication gates
are tracked separately from this historical checkpoint.
