# ASpriteData Frame Swap match and main Swap near match

Selected targets: `_ZN11ASpriteData4SwapEv`, Thumb0x3659a9/1066 bytes,
and `_ZN11ASpriteData5Frame4SwapEv`, Thumb0x36580d/410 bytes. Both are
GLOBAL/default-visible FUNC, pending game/rendering functions. Pinned WCH
69988911f45f44aa0abe5305ed57be7161e1d984 marks same-symbol implementations
matched in rendering/ASpriteData.cpp (1122/450 bytes). Readable source and
byte-XOR endian template are adapted with MIT notice in WCH-LICENSE.txt.
Only ordinary C++ is supplied; no assembly substitutes or target bytes.

Fresh actual MCP retrieved both complete ELF-sized memory extents, all
524/205 instructions over all pages, outgoing references from every
instruction, full calls/xrefs/decompilation and all six helper bodies.
Independent ELF reads confirm every captured instruction and full memory.
Main has1060 instruction bytes plus offsets26..31 c046feff0000: two-byte
alignment and local uint0xfffe. Its LDR at8 reads local literal28;
Ghidra's1060-byte body accounting does not replace the full1066-byte span.
Frame has410 instruction bytes without a separate literal. No dynamic
relocation touches either selected retail extent. There are no GOT/global
or filename references, imports, stack canary or VFP operations in them.

Main makes six ordinary direct Thumb calls, exactly once per helper:
Image0x3656a1/184, Module0x365599/234, Frame0x36580d/410,
FModule0x36545d/136, Anim0x365759/180, AFrame0x3654e5/178.
The proposal independently pins each complete body/hash. Frame has no
outgoing calls. Separate source/verification units keep Frame an ordinary
undefined GLOBAL dependency in main; its selected definition exists only
in its own TU. No absolute binding replaces a compiled definition.

Observed header counts are signed int offsets0/4/8/12/16/20/24; relative
array-offset words are28/32/36/40/44/48/52. Signed imageCount>65534 controls
header and record endian conversion. Counts/offsets are each32-bit.
Actual main strides: Image20, Module10, rectangle16, Frame28, FModule8,
Anim12, AFrame9. The WCH Swap AFrame stride10 differs: Miami main explicitly
traverses bytes at stride9 and supplies only the four16-bit AFrame prefix.
Main defines no helper bodies. Alignment of individual loaded data buffers,
complete object ownership and a combined-program class definition remain
unproven. Partial views are isolated matching declarations, not a shared
runtime header or an ODR compatibility claim.

Frame byte loops cover16-bit offsets0/2,32-bit4/8/12/16,16-bit20/22 and
32-bit24, corroborating the28-byte WCH Frame shape. Reference field names
are provisional. Runtime endian tests and byte-XOR swaps are retained as
ordinary reference source. They must not be optimized into a semantic no-op
or rewritten as byte-pattern instructions to force matching.

WCH config/matches/asprite-data.json explicitly uses-fno-strict-aliasing,
xscale and-finline-limit=70 with GCC4.2.1. The initial Miami proposal uses the
established GCC4.4.0/O2/ARMv5TE/Thumb/PIC/sections/no-exception-unwind flags,
plus xscale and source-supported-fno-strict-aliasing. GCC version and
optimization differences are unresolved until compilation. No claim is
made about original compiler identity. Default bounded6 meaningful
candidates apply; failed/near candidates retain zero credit.

Verified source: src/game/rendering/ASpriteDataFrameSwap.cpp. Main best
source is retained at nonmatching/rendering/ASpriteDataSwap.cpp. Proposed units and full helper/retail/source pins
are ignored build/asprite-swap/units.json and retail-proof.json. Full fresh
MCP is fresh-mcp.json there; verify.py imports current root strict tools and
scopes only isolated ROOT/CONFIG. Compilation completed under the serialized compiler gate. Frame is the
sole submitted match; main exhausted its bounded pass and remains zero credit.
Exact object/linked evidence follows, separately from diagnostic comparisons. Helpers, alignment outside
selected spans, data and full-unit completion receive no selected credit.


## Frame: first candidate exact410 bytes

The first candidate incorporates worker4's independently verified Image
finding: commutative first-XOR source `*first = *first ^ *last` preserves
semantics while reproducing observed compiler load order. The rest of the
reference runtime guard and XOR loops remains unchanged. No volatile,
barrier, instructions, padding or output manipulation was added.

Terminal strict verification output:

```
OK _ZN11ASpriteData5Frame4SwapEv: 410 bytes at 0x36580d (compiled and linked)
```

Complete raw object and original linked symbol SHA-256 both equal retail:
`ecc296f289a4024919694dd441a48fbe6a6729d3ab679909539ea0ca15fe49b3`.
Objdiff3.8.1 reports100% for the selected410-byte function in both original
object and original linked-ELF comparisons against its retail reference.
No diagnostic rewritten view was used. The compiler/reference sections
include two alignment bytes after the selected410; those bytes receive
no selected credit. Container/data-section similarity is not claimed.

Source: `src/game/rendering/ASpriteDataFrameSwap.cpp`. Isolated submission
proposals: `build/asprite-swap/verified-units.json` and
`verified-records.json`; actual config/records/original objects/ELF/reference
and object-objdiff.json/linked-objdiff.json are under `frame-candidate1/`.
No helper or data credit accompanies the sole selected410-byte function.

## Main: six bounded candidates, zero credit

Frame flags remain the original successful flags. Main-only experiments
are preserved independently; source and flags snapshots appear in each
candidate directory and `bounded-candidate-results.json`.

| Candidate | Evidence-driven change | Selected bytes | Result |
|---|---|---:|---|
|1|baseline with learned XOR load order|1068|wrong cold block/epilogue/literal placement|
|2|disable branch guessing|1064|wrong register/control-flow shape|
|3|disable block reorder|1064|wrong early-exit/control-flow placement|
|4|cold prediction on outer count guard|1066|best;30 differing linked bytes in pointer/index setup|
|5|candidate4 plus no tree reassociation|1066|worse;66 differing bytes including XOR loads|
|6|candidate4 with signed relative-offset words|360|wrong compiled extent; rejected|

Candidate4 uses ordinary `__builtin_expect(imageCount > 65534, 0)`, based
on the observed early-return layout and the guard selecting endian-format
conversion. This changes prediction only; it is not recovered original
source or a claim about measured input frequencies. It reproduces all
control flow, internal literal placement, six canonical imported calls and
full1066-byte size. Main's complete function remains unmatched.

Best candidate4 raw symbol hash and original linked hash:

- raw: `31799aadd1b2543cc4dc67a3f5475681d62fa1d877f5ef7b34cacf6821ce41b2`
- linked: `3e0ec58328b65c7bb2b32343f70fc1756611da3c48648962900ca6b825c8f3b3`
- retail: `d7dbf8c5dcd140cb627f8c916465c7dce7a16e27e3337d9964d795b649a27c4d`

The30 differing byte offsets are `0x2ac`, `0x2ae`, `0x2af`, `0x2ca`, `0x2cc`, `0x2cd`, `0x2e6`, `0x2e8`, `0x2ea`, `0x2ec`, `0x2ed`, `0x2ee`, `0x2ef`, `0x2f0`, `0x2f1`, `0x2f2`, `0x2f3`, `0x3be`, `0x3c0`, `0x3c1`, `0x3d6`, `0x3d8`, `0x3dc`, `0x3de`, `0x3f8`, `0x3fa`, `0x3fb`, `0x418`, `0x41a`, `0x41b`.

Expected/actual values are retained individually in bounded-candidate-results.json.
They affect relative offset/index/pointer-add setup, including the inline
rectangle traversal. All offsets and unsigned-word widths remain provisional
compiler/source representations; rejected signedness is not a proof of the
original type. The source restores candidate4's unsigned offsets and baseline
flags, without accepting the no-reassociation or signedness variants.

Direct objdiff against the original full retail ELF rejected its ARMv7
architecture tag. No numeric main objdiff score is claimed; the independent
complete linked byte comparison governs its30-byte mismatch. No additional
reference assembler or toolchain command ran after compiler gate release.

Internal Cygwin GCC child heap errors/retries occurred in candidates2/3/5;
GCC completed and produced objects, then strict verification rejected actual
mismatches. Tool transcript preserves the errors. There was no wrapper retry,
source workaround or extra meaningful candidate. All toolchain processes
terminated and the gate was released before documentation/objdiff work.

The next task is read-only getter/layout investigation. No additional main
compile is authorized merely by finding a new hypothesis. Main1066, helper
bodies, data, literals outside selected code and full-unit completion earn
zero selected credit here. Only Frame410 is proposed for integration.


## Coordinator integration

The coordinator independently retrieved complete selected disassembly and
memory through live Ghidra MCP and reviewed the isolated evidence against
the active unit settings. The complete repository retail record verifies
all nine new functions (1,346 bytes) and preserves all 107 previous matches:
116/8,045 game functions and 4,576/918,742 code bytes. There is no game-data
or complete-unit credit. The two preserved main/Module Swap near matches
remain outside active verification units and earn zero credit.

Confirmed selected-function facts were appended through MCP to the original
Ghidra instruction comments without replacing earlier comments, then read
back exactly. The local annotation capture is
build/swap-family-mcp-annotations.json. Source-level partial-layout and ABI
uncertainties remain explicit; no speculative class/type repair was made.
