# Vehicle local-string verification design

Status: the independently registered production path now verifies the full
464-byte function, its owned 68-byte pool and complete GOT/PLT context. Only
464 game-code bytes receive credit; data/context and complete units remain
zero. [Current production evidence](matches/Structs-Vehicle-local-string.md)
records the implementation and reproduction commands.

The research results and extension proposal below document the measured
invariants that led to this implementation. The original object/link
experiments alone earned zero credit; production credit requires the full
registered record/replay/build pipeline and regression gates.

## Selected extent and provenance

The sole definition is `_ZN7Structs7Vehicle4ReadER10DataStream`, Thumb
`0x29df79`, WEAK/default-visible FUNC, complete ELF extent464 bytes. The
first454 bytes contain182 instructions, followed by `c046` alignment at
454–455 and literal words at456/460. Ghidra's454-byte function-body range
excludes the final10 bytes; the original ELF symbol and complete memory
capture govern the selected extent.

The unchanged root `nonmatching/core/StructsVehicle.cpp` was copied into
ignored `build/vehicle-probe/StructsVehicle.cpp`. Both LF source hashes are
`e0b07ca7c0d0b669694649ffefb451a4eee4382f97905752b29ce37155ddca54`.
It derives from WCH `src/game/world/GameObjectManager.cpp:180` and
`ObjectData.h` at commit `69988911f45f44aa0abe5305ed57be7161e1d984`;
the retained MIT notice is `src/game/rendering/WCH-LICENSE.txt`.

WCH supplies semantic leads rather than an identical Vehicle. Miami has
an observed64-byte base prefix, native ReadFloat calls, count100 and an
allocated integer-array pointer104. WCH offsets and fixed-point conversions
differ. Partial views and offset names establish selected accesses, not a
complete shared header, object size, original meanings, ownership or ODR
compatibility. Miami stores one Boolean byte152 then accesses word156.

Fresh read-only MCP at `http://127.0.0.1:8084/mcp` captured all464 memory
bytes,182 instructions, outgoing references for every instruction, all45
call sites, callers, helpers, filename and tail-word references. Instruction
bytes and full memory independently equal the pinned ELF. Ghidra addresses
are even retail addresses plus `0x10000`.

## Actual object roles

One GCC4.4.0 candidate used `-O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale`. Its object is ARM EABI5
ET_REL, flags `0x05000000`, selected Thumb value1/size464/WEAK/default.

All47 relocations target that selected section. The45 REL THM_CALL(10)
sites use undefined GLOBAL helpers and canonical `f7ff fffe` halfwords,
implicit addend−4. Every offset and target joins the fresh MCP/retail call
graph. The complete offset inventory is inserted below from the captured
object, without prediction.

| Helper | Calls | All function-relative hexadecimal offsets |
|---|---:|---|
| `_ZN7Structs15GameObjectBasic4ReadER10DataStream` | 1 | `0x6` |
| `_ZN10DataStream7ReadIntEv` | 28 | `0xc`, `0x14`, `0x1c`, `0x2c`, `0x34`, `0x3c`, `0x44`, `0x4c`, `0x54`, `0x7e`, `0x90`, `0x98`, `0xb0`, `0xc2`, `0xcc`, `0xe0`, `0xea`, `0xfe`, `0x108`, `0x112`, `0x11c`, `0x126`, `0x130`, `0x13a`, `0x14e`, `0x1a8`, `0x1b2`, `0x1bc` |
| `_ZN10DataStream9ReadFloatEv` | 12 | `0x24`, `0xa0`, `0xa8`, `0xb8`, `0x158`, `0x162`, `0x16c`, `0x176`, `0x180`, `0x18a`, `0x194`, `0x19e` |
| `_Z11CustomAllocjPKcii` | 1 | `0x68` |
| `_ZN10DataStream21ReadAndAllocateStringEv` | 2 | `0xd6`, `0x144` |
| `_ZN10DataStream11ReadBooleanEv` | 1 | `0xf4` |

The remaining two actual REL roles are:

| Role | Offset | Referent | Implicit addend |
|---|---:|---|---:|
| R_ARM_GOTPC (25) |456 (`0x1c8`)| UND GLOBAL NOTYPE/default `_GLOBAL_OFFSET_TABLE_` |358 (`0x166`)|
| R_ARM_GOTOFF32 (24) |460 (`0x1cc`)| LOCAL NOTYPE/default `.LC0`, value0/size0 in input pool |0|

There are no other object relocations. All276 bytes outside the47
relocated words equal retail. This masked diagnostic is not a production
match decision. No copied instructions, fake helper body, output patch or
filler was supplied.

## Decoded consumers and PC anchors

At88, LDR loads r6 from literal456; at90, LDR loads r1 from literal460.
The LDR bases are `Align(start+88+4,4)` and `Align(start+90+4,4)`, both
`start+92`, since start `0x29df78` is word-aligned.

At94, `ADD r6,pc` uses architectural PC **start+98**, two modulo four.
It must not be rounded down. Thus the actual input GOTPC addend is
456−98=358. The linked word is `0x003d5bae`:
`(0x29df78+98+0x003d5bae) mod 2^32 = 0x673b88`.

At100, `ADDS r1,r6,r1` combines the GOT origin and GOTOFF. Literal460
becomes `0xfff45690`; adding it modulo32 bits to `0x673b88` gives
`0x5b9218`. Allocation arguments are count×4, filename in r1, line194
in r2 and kind2 in r3. The BL at104 reaches CustomAlloc Thumb `0x281521`.
Spawn's ADD-PC+34 and allocation offsets do not apply to Vehicle.

## String66, original pool68 and actual output68

Input `.rodata.str1.4` is68 bytes, SHT_PROGBITS, flags50
(ALLOC|MERGE|STRINGS), alignment4, entry size1. The first66 bytes are
the filename including exactly one terminating NUL; two following bytes
are compiler zero alignment. Input `.LC0` is LOCAL NOTYPE/default,
value0/size0; a separate nameless LOCAL STT_SECTION/default/size0 symbol
denotes the same input pool at value0.

Retail `0x5b9218..0x5b9259` contains the66-byte string;
`0x5b925a..0x5b925b` contains two zero bytes. Both66/68-byte sequences
occur exactly once in the pinned file, in allocated read-only SHT_PROGBITS
`.rodata`. Neither has an effective overlapping relocation or overlapping
named sized STT_OBJECT. The preceding Spawn filename ends immediately
before Vehicle's start; `./metatypes.gmap` begins at `0x5b925c`.
Boundary bytes and nearest named objects are recorded independently.
Absence of a named object does not invent a retail `.LC0` identity.

The single normal link selected the **entire unchanged68-byte input pool**
using an exact input basename/CWD selector. It emitted `.vehicle_filename`
at `0x5b9218`, observed size68/flags50/alignment4/entry size1. All68 bytes
equal retail, including both zeros. This was measured after GNU ld, not
inferred from generic SHF_MERGE behavior. `.LC0` was discarded. A correct
nameless LOCAL STT_SECTION/default/size0 symbol survived at the exact
output pool address/index. No allocated section or dynamic relocation
overlaps it. No renaming of input sections, forced byte emission, linker
filler or output patch was used.

## Complete context and hashes

Ordinary GCC context seeds, EABI5 metadata assembly and normal
`ld -shared -Bsymbolic` used all seven ordered pinned API8 NDK DSOs.
Placements were `.plt=0x27e3c8`, `.dynamic=0x673aa0`, `.got=0x673b88`.
Early/late ABS metadata has no allocated payload. The unchanged selected
object was passed as basename `vehicle.o` with the diagnostic output
directory as CWD, matching its script selector.

The newly live-derived context has26,629 symbol metadata rows. Complete
GOT14000/PLT3656 bytes,3497 normalized GOT relocations
(3187 RELATIVE/303 JUMP_SLOT/7 GLOB_DAT),310 imports and3194 global
identity/slot joins passed strict existing helper checks. The entire
selected464-byte span equals retail at its original address. Inputs,
metadata, sources, DSOs and selected object hashes were checked before
and after commands. Output is EABI5 ET_DYN flags `0x05000002`.
This is not a whole-ELF retail match claim.

All five commands returned0. The import-seed GCC driver printed an
internal Cygwin heap child failure followed by its own retry, then
returned0. Logs remain preserved; the wrapper did not retry or change
commands/inputs. No second Vehicle object candidate or link was run.

| Evidence | SHA-256 |
|---|---|
| Retail ELF | `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21` |
| Compiler object | `c750392985f5171cf877d8ef16035d944befd4ea6f126bc37d17f134417115f6` |
| Raw464-byte object symbol | `0075a060e81fcb352d69c215ec8aa1203d701a2111bf078064fd60a46727eddb` |
| Linked/retail464-byte symbol | `66fb726e94ff66e87ef700c93e6c59b743182517ab098f8ff28ffe03bccacf1d` |
|66-byte string including NUL | `233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632` |
|68-byte input/retail/output pool | `f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c` |
| Diagnostic output ELF | `f734b0e82bb2064f4152d644f8eaf6a37835e1f27551aa6249ea58fc9efbaf01` |
| Generic research context digest | `45ef80796ee9a90ce9e77b5233ee7612b0c82bb633a08d3619b51b50cda6aeba` |
| Generated global seed source | `9667d934d6df067dd22c97ce40a5883f7528c97e8fd37316e3c1a87864a3bb12` |
| Generated import seed source | `f909ab2d3cceb467166ece6f739b3772bc8275f8232c876cd4ea596fc0bc2a1d` |
| Generated early metadata | `8d6d69982c81aafe0baaae6b0a3246f29c462da644787431ef0d32560e7f4cc7` |
| Generated late metadata | `e9653f659da10ed712bcb93bf52bc6fe87111a28dc096a1ab1a4b3310c556f47` |

The generic manifest retains the live generator's `miami-got-v1` label
as research machinery only. It is not accepted constructor evidence or
a registered Vehicle replay pin. Actual default linked-context validation
rejects Vehicle as `outside pinned selected-code profile`; explicit
`miami-local-string-v1` rejects this manifest as outside its pinned
profile. Both observed failures are saved in the evidence directory.

## Proposed separate registered profile

Introduce a separate closed context profile, e.g.
`miami-vehicle-local-string-v1`, with explicit build mode
`miami_vehicle_local_string_v1`. Select only this weak464-byte function
and the six actual helper pins in `retail-context.json`. Canonical object
basename should be **`structs-vehicle-read.o`**. A future canonical build
must reproduce/recheck actual object, section and source hashes. The
current `vehicle.o` research manifest name must not be relabeled as
production replay evidence.

The proposed Vehicle-only literal descriptor distinguishes string from
storage and must not silently change Spawn's schema:

```json
{
  ".LC0": {
    "input_section": ".rodata.str1.4",
    "input_offset": 0,
    "output_section": ".vehicle_filename",
    "address": "0x5b9218",
    "size": 68,
    "string_size": 66,
    "padding_size": 2,
    "padding_hex": "0000",
    "sha256": "f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c",
    "string_sha256": "233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632",
    "flags": 50,
    "alignment": 4,
    "entry_size": 1,
    "relocations": []
  }
}
```

Here size pins complete input/output storage; string_size includes its
terminator. Both following zeros are independently pinned. All string,
padding and data credit stays zero. Input/linked nameless section-symbol
invariants are mandatory. Input `.LC0` must explain actual REL24; linked
`.LC0` is optional, but if present must be uniquely local NOTYPE/default,
size0 at the exact pool address/index, never ABS or exported.

Generator/replay must derive a fresh registered digest including this
descriptor and canonical selected-object identity/source pins. Do not
reuse the generic diagnostic digest as a production pin. Preserve old
constructor PROFILE/default and Spawn profile, descriptor, source pins,
digest and76-byte assumptions unchanged, including their regression
tests. Additive dispatch must reject arbitrary profile dictionaries,
cross-profile tags, caller literal overrides and bool/float integer
metadata substitutions.

A Vehicle object validator should require the complete464-byte unresolved
template, exactly47 roles, every helper identity/canonical addend, the
exact68-byte input pool and66+2 partition, and consumers88/90/94/100/104.
Linked validation should retain the complete context checks, exact
selected464-byte extent, measured68-byte pool and section symbol, with
no overlaps, relocations, duplicate/substituted storage or wrong global
identity. No output patch, invented padding or fabricated class layout
should obtain a match.

Negative fixtures should cover every role/addend; PC98 versus rounded96;
aligned LDR bases92; registers/literal words/allocator target and arguments;
pool68 versus66 or added bytes; terminator/interior NUL; either trailing
zero; string/pool hashes; flags/alignment/entry size; section-symbol
metadata/multiplicity; optional `.LC0`; canonical basename/input joins;
imports/globals/multiplicity; EABI; context/source hashes and credit types.
Constructor and Spawn fixture/replay behavior and existing matches must
remain unchanged.

Only a separate reviewed production extension, fresh pinned retail
record, clean recorded-context build, complete source/linked-byte checks,
negative fixtures and normal repository/CI gates can support a later
selected464-byte game claim. Helpers, filename/padding, seed code, ABS
metadata and whole-unit completion remain uncredited.

## Ignored evidence index

`build/vehicle-probe/` retains `fresh-mcp.json`, `fresh-related.json`,
`retail-context.json`, `retail-literal-boundaries.json`,
`source-provenance.json` (a pre-probe snapshot), `object-report.json`,
`terminal-research-summary.json`, `existing-profile-rejections.json`,
compiler logs and `probe.py`. Its `normal-link-candidate1/` retains the
unchanged object, linked ELF, script/map, context manifest and generated
sources, `prepared.json` full input hashes, `diagnostic-result.json` and
all command logs. `link_probe.py` records the recipe. Binaries remain
local evidence, not source deliverables.

## Implemented production verification

The explicit mode `miami_vehicle_local_string_v1` selects only the closed
`miami-vehicle-local-string-v1` profile and canonical structs-vehicle-read.o.
The versioned context includes the independently checked 68/66/2 pool/string/
padding descriptor, semantic digest
55e80275ea23787230898d59c371b5305d0aef63eaa3575634fdb8161695eb64,
and early metadata pin
8d6d69982c81aafe0baaae6b0a3246f29c462da644787431ef0d32560e7f4cc7.
The constructor and Spawn defaults, context bytes, descriptors, source pins
and recorded matches remain unchanged.

The complete pinned-retail record and rebuild preserve 106 earlier game
matches and verify all 464 Vehicle bytes. All 241 tests pass with required
ARM fixtures, including 63 new Vehicle tests. Canonical map input ownership,
section identity, parsed/disk/input/output snapshots, full context and byte
proof precede the separate diagnostic view. No borrowed section or filler
supplies the filename; it is the ordinary source's compiler-owned pool.
