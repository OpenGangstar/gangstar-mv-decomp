# HUD drawable registration bounded research

Two related pending game/hud functions are reserved:
_ZN11CHudManager21regDrawableComponentsEv, Thumb0x2b6571/300 bytes,
SHA-256 2de27ed99c3b1cca0bce3c5da95f80c819ef0d140b3c491040ff8735d18c0e25;
and _ZN11CHudManager23unregDrawableComponentsEv, Thumb0x2b6421/300 bytes,
SHA-256 c514036bf07ac2b1d0cae5a7fd49e136babc018c9680226e231fc294a5eb594f.
Both are GLOBAL/default methods. The unique same-symbol pinned WCH
counterparts are matched game CHudManager.cpp,244 bytes each. Source/header/
config provenance was independently checked against commit
69988911f45f44aa0abe5305ed57be7161e1d984. The MIT notice is retained in
src/game/rendering/WCH-LICENSE.txt. Neither source similarity nor equal
paired behavior establishes any Miami compiler match.

Own fresh actual MCP captures each full300-byte extent/137 instructions,
every outgoing instruction reference, callers/callees and function metadata.
Memory equals the pinned ELF. Each selected function has thirteen static
direct Thumb call sites, with no computed call, selected GOT/global load,
literal pool or effective dynamic relocation. Existing default direct-call
binding verification can represent the selected code without a new context
profile. Four bounded candidates were compiled; none matches. No code, data, helper
or unit credit is claimed.

Each method obtains Application::GetInstance once. It iterates an observed
pointer range beginning at this212 and ending at216. The loop index is
unsigned, compared against the unsigned conversion of end-begin, and the
source reloads the range as ordinary accesses after callbacks. Each element
is converted to its IDrawable base before the appropriate application call.
After the loop, eleven fixed component pointers at offsets160,164,168,172,
180,188,176,192,196,204,200 are submitted in that order. Registration and
unregistration differ only in the called application method identities.
There are no selected null skips: a null element converts to null and is
still passed to the external helper. No invalid-range policy or component
cache is added.

All actual element-to-drawable conversions preserve null and otherwise add4.
The ordinary source models this with declaration-only IUpdatable, IDrawable
and ITouchable bases of an incomplete HudElement ABI view, following the WCH
hierarchy lead. The freshly captured76-byte Miami HudElement constructor
independently establishes vptrs at0/4/8. It does not establish full shared
headers, complete base interfaces, sizes, allocation or metadata ownership.
No interface object, destructor or virtual method is instantiated or defined;
all compiler allocation and metadata emission must still be inspected.
The selected code uses normal C++ base conversion rather than pointer
arithmetic, function-pointer calls or a synthetic conversion helper body.

Fresh full188-byte CHudManager constructor evidence clears words212/216/220,
consistent with the observed three-pointer vector storage. The selected
method accesses only the first two. The source uses an explicit pointer
range rather than importing a complete STL implementation. WCH's restricted
pointer-vector header was read as provenance, not copied as a new library.
The source's observed manager fields and opaque spans stop at the end pointer;
this is not the complete constructor extent or an allocation-ready class.

Full fresh direct dependencies are Application::GetInstance0x282409/20,
RegisterForDrawingOnHUD0x287f4d/744, and
UnRegisterForDrawingOnHUD0x2854ed/56. Exact complete hashes and identities
are recorded in elf-context.json and proposed-unit.json. Each method passes
application this in r0 and IDrawable* in r1, matching the pinned Application
header and actual helper instructions. The helper's own global/allocation
logic is outside selected code and receives no matching credit. Existing
singleton proof is reused solely as a full immutable direct-call pin.

Direct callers are enable for registration and disable/free for
unregistration. Their complete recent fresh captures remain in the related
update-registration research directories: enable28 in
build/hud-manager-reg-updatable/related-mcp.json and disable34/free914 in
build/hud-manager-unreg-updatable/related-mcp.json. Their identities are also
reported by each new selected capture. No extra caller body is reconstructed.

Own retained source is nonmatching/hud/CHudManagerDrawable.cpp. Evidence is under
build/hud-manager-drawable: mcp.json, related-mcp.json, elf-context.json,
provenance.json, wch-source-pins.json, proposed-unit.json and read-only capture
drivers. The isolated unit initially uses the established GCC4.4.0/O2/Thumb
ARMv5TE PIC/xscale baseline. No compiler setting is introduced to hide
metadata or force a source-independent byte pattern. Raw object roles, allocated sections, normal linked bytes and real objdiff
were inspected under an explicit serialized compiler gate, with the bounded
results below.

## Bounded terminal results

Four valid candidates were tested without any compiler-output patching:

| Candidate | Source/flag hypothesis | Result |
| --- | --- | --- |
| 1 | Ordinary unsigned for-loop, baseline flags |300 bytes each, two linked byte differences each |
| 2 | Equivalent guarded do-while loop |300 each, altered register allocation |
| 3 | Candidate1 plus pinned WCH -fno-strict-aliasing | same complete function bodies as1 |
| 4 | Candidate3 with size>index expression rather than index<size | same complete function bodies as1 |

The accepted bounded stop follows three identical candidate1/3/4 bodies with
no new independent evidence to justify further variants. Reversing the source
comparison is semantically equivalent; its unchanged output is documented,
not represented as new byte progress. Candidate2 and every original source,
object, normal linked ELF, config and retail record remain preserved. Cygwin
internal fork retries emitted warnings during candidates1/4 but ultimately
produced valid objects; no environment failure is counted as a source result.

The retained candidate1 loop is ordinary readable C++. Exact selected flags
are -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale, with GCC4.4.0. WCH's extra aliasing flag was an unsuccessful
explicit later hypothesis and is not misreported as candidate1's setting.
Current retained source differs from immutable candidate1/source.cpp only in
the leading license-location comment after relocation into nonmatching. The
compiled historical source pin remains in complete-object-proof.json.

Each best300-byte normal-linked body differs from retail only at offsets70
and73 (hex46/49). Retail uses cmp r4,r2 followed by unsigned blo; the candidate
uses cmp r2,r4 followed by unsigned bhi. These comparisons have equivalent
unsigned semantics but different instruction bytes. All other298 bytes of
each body, including every resolved call and pointer conversion, agree. No
claim is made that298 bytes can receive partial verified-function credit.

Original strict validation accepts all26 complete canonical REL10 roles
(thirteen per selected function), each original call bytesfff7feff and
implicit addend-4, against the three actual complete Thumb helper pins. This
proves relocation framing, not full code equality. Both objects and normal
ELFs have only the two300-byte selected allocated text sections, with no
extra data, BSS, RTTI, vtables, destructor or interface body. There is no
outside alignment tail in these300-byte extents. No source padding, volatile,
manual register constraint, branch patch or rewritten view was used.

Real objdiff3.8.1 reports99.41606% raw and99.89051% linked for each original
candidate1 function. Both remain nonmatching; neither score is100%. Complete
raw symbol hash isd3832872f43b68db2696176c22aaf993089ec926d2cacf3fa1be3a52f7075bf5
for each body because unresolved callee names are relocation metadata. Normal
linked hashes differ by helper: registration
df10a6dfc32d7f8e083b6f182a3f6e3cd1d4f8d41e9fe544eb0fedfb42c0fbb2,
unregistration
cc480904165175e9a4bc3b465a24e35465650b7c0295707ffb8124ed6426782b.
Whole original object SHA-256 is
4fa048a33a023827620d7a6a4304e02b7e3c4b301f00e9807b8a5495ee7007cd;
whole normal ELF SHA-256 is
150ec05fca4fad17878469966ce419f4b8a4953982c288f31bc7481207da4d08.

Evidence under build/hud-manager-drawable includes candidate-summary.json
with all four complete inventories, research-status.json with verification
unit null and zero credits, and candidate1 diagnosis/instruction differences,
objdiff-object.json/objdiff-linked.json, complete-object-proof.json,
source.cpp and original base/target artifacts. Original artifacts, rather
than a normalized display, establish the mismatch. All toolchain/report
processes are terminal and the compiler gate was released. No active unit
or production match is registered; a future attempt requires independently
new evidence rather than more commuted comparison variants.
