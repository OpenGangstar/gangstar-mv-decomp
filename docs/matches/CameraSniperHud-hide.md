# Camera and sniper HUD hide pair

Status: both complete selected functions verified exact, 432 game-code bytes.
Dependency/data/metadata credit remains zero.

The exclusive selected functions are GLOBAL/default Thumb
`_ZN10CCameraHud4hideEv` at `0x2b4ab5` (216 bytes, SHA-256
`a87bf0c9814690b5fa9c10117c18fd7f88f7dea24e24013acfe3fad8bae126c6`)
and `_ZN10CSniperHud4hideEv` at `0x2b81ed` (216 bytes, SHA-256
`478fca9470635a9cd3dea6c7845ebd5744e10f2999c38f5be28b98b13f4b67c5`).
Fresh read-only Ghidra MCP capture independently equals all original pinned
retail bytes. Each has 108 instructions, eighteen computed virtual calls,
no direct calls, no literal/GOT accesses and no effective relocation.
Every instruction's outgoing references were retrieved before source.

## Provenance and semantic adaptation

The source adapts the matched WCH `CCameraHud.cpp:107` and
`SniperHud.cpp:100` at pinned commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, under the MIT license retained
as `src/game/hud/WCH-LICENSE.txt`. WCH's game/HUD catalogue rows are
212-byte matched methods at `0x322dd5` / `0x325c79`. No complete WCH class or
manager layout is imported. Its reference settings use GCC4.2.1 O2 Thumb
ARMv5TE xscale and no-strict-aliasing; the initial Miami proposal uses the
established GCC4.4.0 baseline plus xscale/no-strict-aliasing, pending proof.

Both Miami methods first clear the byte at this+4. They reload the manager
pointer at this+16 before every call and dispatch through component
vptr+12. Manager offsets, in order, are
40,72,76,80,156,160,164,168,172,180,188,208,176,192,
then camera132 or sniper128, then136,140,124.
The methods differ in that one manager slot only; their declarations and
caller addresses remain separate. WCH's manager is at this+12 and its slot
sequence is 36,68,72,76,136,140,144,148,156,160,164,184,188,152,168,
then camera116 or sniper112, then120,124. These offsets are not reused.

## ABI and evidence limits

Both actual C1 and C2 constructor extents (48 bytes each) were freshly
captured. They initialize visible+4, store words+8/+12, install the observed
vtable address point and store the input manager at+16. The words are named
visibilityBitsLow/High as a provisional view; hide does not read them.
The full show methods (362 bytes each) and IHud::isVisible (4 bytes) were
captured as related context. No source allocation, constructor, destructor,
RTTI or vtable definition is supplied.

The actual IHud, camera and sniper vtables are 32 bytes at
`0x642ee8`, `0x642f08`, `0x642fa0`. At the address point+8 they have slots
show,hide,isVisible,isWalkingHud,isDrivingHud,isFlyingHud. The camera and
sniper hide entries are the exact selected Thumb symbols. IHud does not
have a virtual destructor in this observed table. HudElement's 124-byte
vtable at `0x6434f8` proves the primary destructor pair, update(double),
then hide slot+12; hide resolves to `0x2b82e1` (16-byte actual method,
also freshly captured). Only this primary dispatch prefix is declared.
Concrete runtime component classes may override hide; none are asserted.

Selected methods have no statically resolved direct callers in MCP.
Full CHudManager::hide (66) and sniping (80) were captured as dispatch
context, not falsely described as named direct calls to either target.
The vtable words are checked against original ELF identities separately
from Ghidra's loader-relocated pointer values.

All class definitions are isolated ABI views, with ordinary virtual calls
and pointer-slot reads. They are not complete shared headers, allocation
contracts or a whole-library ODR claim; unify them only after central ABI
review. No artificial padding, absolute function pointers, stubs, manual
vtable arrays, output patches or dependency bytes are introduced.

## Reproduction artifacts

Own ignored `build/hud-hide-pair/` contains fresh-mcp.json,
related-mcp.json, callers-mcp.json, vtables-mcp.json and their read-only
capture drivers; retail-proof.json records original metadata/body pins
and full vtable words. proposed-units.json is isolated and inactive.
Source is `src/game/hud/CameraSniperHudHide.cpp`. Final candidate artifacts are retained under `candidate-1/`.

## Terminal verification

The first authorized candidate completed exit0, with no source or flag
iteration. The toolchain printed a Cygwin child heap/fork warning and
retried internally; the same compiler command then emitted a complete
valid object. This was not hidden or counted as a missing-output retry;
`candidate-1.log` retains the original stderr and successful verification.

```text
OK _ZN10CCameraHud4hideEv: 216 bytes at 0x2b4ab5 (compiled and linked)
OK _ZN10CSniperHud4hideEv: 216 bytes at 0x2b81ed (compiled and linked)
```

For both methods the complete original compiler-symbol SHA, retail SHA
and normally linked-symbol SHA are identical to the selected pins above.
Real objdiff3.8.1 reports100% for both selected methods in both raw-object
and linked comparisons. No relocations exist in either original object
or linked output, so no relocation masking/projection is involved.
The original object has exactly the two nonempty allocated text sections
and exactly the two sized function definitions; there are no emitted
class vtables, RTTI, helpers or allocated dependency/data bytes. show is
declared before hide, retaining the observed undefined external key
function and preventing accidental hide-only class metadata generation.

Source SHA-256 is `0a1d3e9e583a8f163ead93d41f531f3b3d9aa1aeb8d03d092cabfdb2a275500d` (canonical LF).
Original object SHA-256: `346e6cc9135acebacb0341e39ae10da867b65a3d71628dce603f0d808d9db3cd`.
Original linked ELF SHA-256: `bbf54ab65eae965efbf9a1fbebf62e00ce23534ddd5a65c27993f6afc6a32bab`.
`comparison.json`, `complete-object-proof.json`, `source-hashes.json`,
original source snapshot, proposed-units.json, records.json,
objdiff-object.json and objdiff-linked.json retain exact proof.
The standalone proposal is not a shared-header/whole-library claim.


## Coordinator production integration

The coordinator independently captured the selected functions through live
Ghidra MCP and reviewed original object, normal linked, namespace/source and
partial-interface evidence. All seven configured HUD visibility functions
reproduce 2,058 complete retail code bytes. Full repository record and rebuild
preserve all preceding 130 matches and reach 137/8,045 game functions and
6,920/918,742 code bytes. All 300 regression tests pass with required ARM
fixtures, plus repository and generated-progress checks. Data and complete
translation-unit credit remain zero; natural alignment tails are excluded.

Confirmed facts were appended to existing Ghidra instruction comments and
read back exactly; local capture is build/hud-visibility-mcp-annotations.json.
The show routines' logical 64-bit flag view is supported by matching code
and the observed words at 8/12, not a recovered original typedef or complete
class alignment. Actual declaration-only methods isolate selected bodies;
original metadata ownership and combined-program ODR remain unproved.
Walking show's known getTouchRegion slot declaration is corrected in the
current source and independently recompiled by the complete retail gates.

All preceding units/evidence and four context records remain unchanged.
Seven preserved near matches still earn zero credit. Clean-clone replay and
CI are the final publication gates for this batch.
