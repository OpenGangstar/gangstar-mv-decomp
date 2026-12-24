# ASpriteData Image and Module byte conversion

Status: Image184 complete object and linked bytes exact. Module remains an
unmatched234-byte candidate with zero credit after bounded attempts. Coordinator
integration and independent checks govern Image progress credit.

Selected symbols are _ZN11ASpriteData5Image4SwapEv, Thumb0x3656a1/184 bytes,
SHA764c73ac00d4df0529c7f34acac310cad9081b083f32fa838448f343f6321e4a,
and _ZN11ASpriteData6Module4SwapEv, Thumb0x365599/234 bytes,
SHA1b4f2240b6289e0e487389922fba19e36e489d918d6d62600b4d993efb7c2d42.
Both actual catalogue rows are rendering/game/pending; actual ELF definitions
are GLOBAL FUNC. Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 marks
both unique same-symbol counterparts matched game in ASpriteData.cpp.
Sources adapt rendering/ASpriteData.cpp and core/ASpriteData.h, with retained
MIT notice in src/game/rendering/WCH-LICENSE.txt.

Actual MCP at127.0.0.1:8084 retrieved complete memory/instructions,
metadata/decompilation, callers/callees, incoming refs and outgoing refs
from every selected instruction. Captures are
build/aspritedata-image-module-mcp.json and related main-Swap context in
build/aspritedata-image-module-related.json. Independently pinned complete
ELF extents/bytes/hashes are build/aspritedata-image-module-elf.json.
Ghidra addresses add0x10000 to even retail addresses. No Ghidra writes.

Neither function calls any helper, accesses globals/GOT/local strings, nor
contains a literal pool. Their sole identified direct caller is main Swap.
That caller independently confirms Image20-byte and Module10-byte strides.
Image touches four32-bit words at0,4,8,12 and leaves finalword16 untouched.
Module tests bytekind0: zero exchanges byte spans2..3 and4..5; nonzero
exchanges the unaligned four-byte span1..4. Both paths then exchange6..7
and8..9. WCH's matched Module source lacks the nonzero variant; Miami
instructions establish that additional branch independently.

Each span uses the observed repeated local int1/byte-endianness test, then
an XOR exchange loop between inward byte pointers. ADD/SP placement and all
branch/loop bytes are included in the full selected extents. Ghidra's
decompiler removes these branches as unreachable on the little-endian
target and prints return-only functions, but the actual instructions retain
the guards and loops. Returning immediately would not reproduce those bytes.

Standalone source keeps the readable WCH XOR/endian algorithm without
volatile barriers, inline instructions or output patches. Module expresses
the overlapping nonzero variant as an ordinary byte span, avoiding an
unaligned typed32-bit lvalue. The short fields and names width/height are
WCH layout leads aligned with observed offsets; the four-byte variant's
gameplay meaning is not established. The partial nested declarations only
provide the observed storage and mangled scope; no full ASpriteData runtime
interface, shared-header compatibility or class ODR claim is made.

Pinned WCH config/matches/asprite-data.json uses GCC4.2.1 with
-fno-strict-aliasing, xscale tune, inline-limit70 and other established flags.
Miami candidate initially uses current GCC4.4.0 baseline Thumb ARMv5TE PIC
flags plus xscale tune and the source-supported -fno-strict-aliasing. This is
a compiler hypothesis to test, not proof of original flags or source types.
Up to six meaningful candidates per function follow explicit coordinator gate.

The exact source is src/game/rendering/ASpriteDataImageSwap.cpp. Module research
is preserved separately in nonmatching/rendering/ASpriteDataModuleSwap.cpp.
The active Image-only proposal is build/aspritedata-image-unit.json and
expected retail record is build/aspritedata-image-records.json. Module's
explicit zero-credit diagnosis/proposal is build/aspritedata-module-research.json.
The historical two-candidate configuration and ignored verifier harness are
build/aspritedata-image-module-units.json and
build/aspritedata-image-module-verify.py. It imports current main tools and
scopes only own ROOT/CONFIG. Whole object symbol spans and original linked
symbols must match complete retail bytes independently. No helper, padding,
data or neighboring function receives selected credit.

The initial Image candidate was184 bytes but loaded the first XOR's operands
in the opposite order. Changing the equivalent expression from
`*first = *last ^ *first` to `*first = *first ^ *last` reproduced all184 bytes.
Its original object and linked symbol both have the complete retail SHA above,
with no relocations. Actual files are build/aspritedata-image-module/base/
aspritedata-image-swap.o and aspritedata-image-swap.elf; corresponding target
object is in target/. Reports image-object-objdiff.json and
image-linked-objdiff.json both score100% against complete original bytes.
A later no-guess-branch-probability flag probe changed Image to196 bytes and
was discarded; its original baseline flags were restored and independently
passed again. The final flags are baseline+xscale+-fno-strict-aliasing only.

Five meaningful Module candidates were compiled:

| Attempt | Ordinary candidate | Result |
|---|---|---|
| 1 | Size-based byte-span helper, kind-zero branch first | 234 bytes, cold blocks reversed |
| 2 | WCH-style typed helper, char[4] view for unaligned variant | Same234-byte output |
| 3 | Invert the source if/else order | 234 bytes, different unmatched branch layout |
| 4 | Typed helper with -fno-guess-branch-probability | 248 bytes, unmatched |
| 5 | Switch with zero/default variants | Same234-byte output as attempts1/2 |

The early stop rule applied after three materially different source forms
yielded identical unmatched output. Readable typed-if source is retained.
Its complete raw symbol SHA is
840550f80cd87d65f7042970e15c71f42934e6e2ff16bc1939699ee562895700,
which differs from the pinned retail SHA. Module has no successful candidate
linked proof. Objdiff module-near-object-objdiff.json scores89.5812%.
The first difference is+8: retail BNE displacement0x58, candidate0x47.
The expected secondary-short loop is placed before the nonzero-color loop
out of line; the candidate reverses those two blocks. No branch/address or
output-byte patch was attempted. Full selected size and semantic similarity
do not earn matching credit.

Original failed sources/objects/configs are retained under
build/aspritedata-swap-candidates, including span, typed, inverted-if,
no-probability and switch attempts and the discarded Image flag probe.
Successful Image checks and every final compiler/as/ld process reached
terminal completion before gate release. Cygwin heap warnings recovered
internally; no source iteration is counted for those environment retries.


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

Update 2026-12-24: Module (0x365599, 234 bytes) is now matched and selected in tu-asprite-data. The word at +1
is swapped as an `int`. In that unit the `int` swap stays a call until after branch prediction, which gives
retail's order of the two cold blocks. The nonmatching source and the C6 checkpoint named here were removed.
