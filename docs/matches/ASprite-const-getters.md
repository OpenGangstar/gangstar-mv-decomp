# ASprite const record getters

Status: second group candidate reproduces all five complete raw and linked functions,74 bytes. Coordinator integration governs game progress credit.

Exactly the five const one-index getters are selected; the earlier near-match two-index GetAFrame is excluded. All are pending game/rendering in the current Miami catalogue and absent from configured units. Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 marks each same-symbol source implementation matched in ASprite.cpp. WCH sizes are16/14/16/14/16 for Anim/AFrame/Frame/FModule/Module; Miami FModule is12.

| Symbol | Thumb | Bytes | Relative offset field | Record stride | Retail SHA-256 |
|---|---:|---:|---:|---:|---|
| `_ZNK7ASprite7GetAnimEi` | 0x363479 | 16 | 48 | 12 | `e78ebd5c1caf48787bd1a36b4f7bdce68ba6d9ecfd3bb1fca8415d0bf6b6de8f` |
| `_ZNK7ASprite8GetFrameEi` | 0x363499 | 16 | 40 | 28 | `c92fa865c0277174251ad3b0555bb17b6622b634399a155bea80bd2a486923e2` |
| `_ZNK7ASprite9GetModuleEi` | 0x3634b5 | 16 | 32 | 10 | `ffc1173151b92c8f03d0fefb9f87a8685b5abc6c257034ebf12a152b9b179ebe` |
| `_ZNK7ASprite9GetAFrameEi` | 0x363489 | 14 | 52 | 9 | `92df973f8b1bc963166102180c96225cb2d74c79d71924b71ca8966abcbac0f9` |
| `_ZNK7ASprite10GetFModuleEi` | 0x3634a9 | 12 | 44 | 8 | `ff5e6be32491389799a2a81cc0d87dee86a4adf1d4f1a61758e8240e2fe816fe` |

Fresh actual MCP retrieved complete selected memory/instructions, every outgoing reference, call graphs and incoming xrefs. All selected instruction bytes and memory independently equal the pinned ELF; no dynamic relocation touches them. None has an outgoing call, GOT access, PC-relative literal, branch loop, hidden result buffer or additional selected data. Direct identified caller-site counts are Anim1/AFrame0/Frame31/FModule29/Module27; zero identified sites does not establish unused code. No named GetImage entry exists.

Each reads the sprite data pointer at this+4, then the corresponding relative-offset word, adds blob base plus relative offset, then adds scaled index and returns an address in r0. Frame28,Module10,Anim12,FModule8 andAFrame9 corroborate independent main-Swap record strides. GetAFrame returns an explicit nine-byte stride rather than relying on a ten-byte WCH Swap AFrame declaration.

Related constructor C1 at0x3633c9/52 and destructor D1 at0x363e91/76 were freshly read. Constructor actual GOT-slot identity resolves _ZTV7ASprite at0x6511a8, adds the eight-byte address-point header and writes vptr0, then clears data4. The actual16-byte vtable contains only two header words and the D1/D0 destructor slots. Live Ghidra table function pointers include its0x10000 relocation bias; original ELF values and effective RELATIVE relocations establish their actual identities. This supports a declaration-only virtual destructor plus data-pointer prefix naturally placing data at4; no fake padding word or emitted destructor/vtable/helper body is supplied. Constructor/destructor/vtable are context only and receive no credit. The full class continues beyond this prefix.

Ordinary source adapts pinned WCH getter bodies, retaining MIT notice in rendering/WCH-LICENSE.txt. Named intermediate typed-array pointers preserve the semantic base-before-index expression. Scalar/header offsets and record extents derive from actual instructions and prior Swap/Frame context. Field names/types and return pointee declarations remain provisional: Itanium mangling records const-method qualification and parameter int, but not these return types. Actual use establishes pointer return and byte stride, not complete pointee identity, original signedness, valid index range, ownership or serialization version.

The source duplicates isolated partial ASprite/ASpriteData/SpriteData views for this verification TU. It does not install a common header, prove combined-program ODR compatibility or define a complete runtime object. Its declaration-only virtual destructor establishes the observed prefix ABI without adding implementation or virtual dispatch to the selected methods. No previously matched source or shared header changed.

Proposed source: src/game/rendering/ASpriteConstGetters.cpp; ignored proposal build/asprite-swap/getter-units.json. Initial flags are established GCC4.4/O2/ARMv5TE/Thumb/PIC/sections/no exceptions-unwind, xscale and source-supported-fno-strict-aliasing. The latter is explicit in pinned WCH asprite-startup flags and independently reproduced Frame/Image swaps. Leaf getter source/flags still require their own compile/object/linked proof; no compiler identity claim follows. Bound any candidates to the authorized default6.

Fresh captures are build/asprite-swap/getter-context.json, getter-related-layout.json; independent full retail/helper/type evidence is getter-retail-proof.json and getter-layout-proof.json. verify_getters.py imports current coordinator tools and scopes only isolated ROOT/CONFIG. Compilation completed under the serialized compiler gate; terminal proof follows. Main Swap remains the separate exhausted zero-credit near match; getter context alone does not authorize another Main compile. No destructor, vtable, dependency, data, alignment padding or full-unit credit is proposed.


## Terminal object, linked and objdiff evidence

First candidate produced exact raw Anim/Frame/FModule/Module functions but
GetAFrame differed despite its correct14-byte size. The ordinary WCH byte
expression grouped unsigned relative offset and scaled index before blob
addition. Second candidate changes only that getter to an opaque
`typedef unsigned char FrameBytes[9]` array view: derive the typed array
base from blob plus relative offset, add index, then return its byte address.
This records the independently observed nine-byte extent without guessing
record fields or calling a helper. No volatile, barrier, padding, fabricated
class member, inline instructions or output patch was used. All other
function bodies and flags remain unchanged.

The second candidate completed with terminal exit0. Strict current tools
verified original compiled and linked extents16/14/16/12/16 at their exact
retail addresses, total74. Every full raw and linked symbol hash equals the
retail hash in the table above. No relocation touches any selected symbol;
all are original GLOBAL/default definitions. No helper implementation,
destructor or vtable body was emitted. No additional main-Swap attempt ran.

Actual objdiff3.8.1 original-object and original-linked-ELF reports show100%
for each selected function against the isolated retail reference object.
No rewritten view is involved. GetAFrame's two compiler section-alignment
bytes are outside its selected14-byte extent and receive no credit.
Container/whole-object metadata or data-section similarity is not claimed.

GCC printed an internal Cygwin child heap failure/retry in each candidate,
then produced the compiler object. There was no wrapper retry or source
workaround. The first verification failure was a genuine byte mismatch;
the second was success after the one documented ordinary source change.
All gcc/as/ld and objdiff commands terminated before the gate was released.

Final source: src/game/rendering/ASpriteConstGetters.cpp. Proposal and retail
record subset are build/asprite-swap/getter-units.json and
getter-verified-records.json. All final original artifacts/config/records,
source snapshot, terminal-summary.json, object-objdiff.json and
linked-objdiff.json are under getters-candidate2-typed-bytes/. Candidate1
object/disassembly/source snapshot remain separately preserved. Source hashes
below distinguish physical Windows bytes from canonical Git LF content.

- Physical source SHA-256: `7be79feabe18ef49a8b27eb68e2483b7ece9de211ee13676f94437e686c8e7dc`
- Canonical Git source SHA-256: `622a8e089ba237c42ecf996587001b71dd9524c3d5c7e926114ccdd2d8d8e718`

The new typed-byte-array result supplies compiler-expression evidence for these leaf getters only. It does not establish a main-Swap fix or authorize an extra exhausted-target iteration. Partial class, return-type, field signedness and runtime compatibility limits above still apply. Dependencies, data, padding and complete-unit credit remain zero.


## Coordinator integration

Independent source and original-output reviews passed. The complete retail
record preserves 116 previous verified functions and verifies all thirteen
new selected functions (266 bytes): 129/8,045 game functions and
4,842/918,742 code bytes. Data and complete-unit credit remain zero. Previous
unit settings, existing database rows and preserved zero-credit near matches
remain unchanged. Full repository rebuild and integration gates follow.

The coordinator independently retrieved selected bytes, disassembly,
function metadata and calls through live MCP. Confirmed selected facts were
appended to existing Ghidra instruction comments and read back exactly;
local capture is build/accessors-stat-serializers-mcp-annotations.json.
Partial types and other documented uncertainties were not promoted into
unverified signatures or complete layouts.
