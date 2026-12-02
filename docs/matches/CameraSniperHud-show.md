# Camera and sniper HUD show research

Status: both complete selected methods verified exact, 724 game-code bytes.
No padding, data, metadata or dependency credit.

Reserved GLOBAL/default Thumb methods are `_ZN10CCameraHud4showEv`
`0x2b4949`/362 (SHA256 ddb1a360d2ab270ec8f5df9be9f4c04c11367383439196a78d410f2cf6ba3cc3)
and `_ZN10CSniperHud4showEv` `0x2b8081`/362
(SHA256 5c57506e47767973cb8d3f65bac374f6d0ef4fb44d482d1bf747d546d2e6312a).
The current catalogue marks both pending game/hud. Fresh actual MCP reads
match the entire original retail spans. Every181 instructions and outgoing
references per method were captured; there are seventeen computed BLX calls,
no direct calls, literals, GOT accesses or effective relocations.

Pinned WCH matched counterparts at commit
69988911f45f44aa0abe5305ed57be7161e1d984 are CCameraHud.cpp:130
(0x322c5d/376) and SniperHud.cpp:123 (0x325b25/340). Their MIT license is
retained in src/game/hud/WCH-LICENSE.txt. Only the ordered conditional-show
algorithm is adapted; Miami fields, component order and masks are freshly
verified. Neither reference size nor its complete layout establishes Miami.

Each method sets visible byte+4, reads flag words+8/+12 and manager+16,
then conditionally dispatches via component primary vptr+16. Low-word
bitâ†’manager-offset pairs are 0â†’40,5â†’72,26â†’76,6â†’80,7â†’156,10â†’160,
29â†’164,27â†’168,13â†’180,12â†’188,8â†’208,25â†’176,28â†’192. Camera bit31
shows132/136/140; sniper bit30 shows128/136/140. Both finally test
high-word bit0 (logical bit32) to show124. Hide's extra component172 is
not shown by either complete show body and is not invented here.

The two-word unsigned long long field is a source hypothesis backed by
actual word accesses and constructor writes; original spelling and
alignment contract are not proven. All flags and manager reads remain
ordinary member accesses, so virtual calls can alter subsequent tests.
No cached initial mask or manager substitutes for those reloads. The
constructor-derived prefix and fresh actual primary vtables support the
six IHud slots and HudElement destructor pair/update/hide/show prefix.
Concrete runtime element types remain unspecified.

Derived hide is deliberately declared before selected show in this
isolated translation unit, making the already real, externally defined
hide its key function. Inherited primary slot order remains show/hide,
as proven by both actual32-byte tables. This legal declaration choice
prevents this isolated source from also owning class metadata. It does
not reconstruct original translation-unit ownership or declaration
order and introduces no phantom member or helper definition. The
HudElement destructor is also only declared, never synthesized.

These are partial ABI views, not allocation-ready shared headers or a
whole-library ODR proof. In particular the hide reconstruction exposes
two words while this source expresses one logical64-bit mask. Shared
header consolidation must review that representation centrally; no hide
source or evidence has been modified. No vtable arrays, absolute function
pointers, manual barriers, padding, output patches or borrowed metadata
bytes are supplied.

Fresh evidence is in own build/hud-show-pair/fresh-mcp.json,
related-mcp.json and vtables-mcp.json with capture drivers. Related fresh
captures cover both constructors48, HudElement::show10 and the full
CHudManager::sniping80 dispatch caller; previous complete related hide
captures remain immutable in build/hud-hide-pair. No static direct
caller is asserted where MCP only resolves computed dispatch. Original
ELF vtable identities remain distinct from Ghidra loader-relocated words.
retail-proof.json and proposed-units.json are inactive isolated proposals.
Source: src/game/hud/CameraSniperHudShow.cpp. The first candidate verified the proposed GCC4.4.0 Thumb
baseline+xscale/no-strict-aliasing flags against complete raw and normal
linked bytes. The compiler gate was released after terminal verification.


## Terminal verification

The first ordinary candidate completed exit0 with no source or flag
iteration. The retained candidate-1.log includes Cygwin child fork/heap
warnings and the compiler's internal retries; the same compiler command
then emitted the complete valid object. No manual retry changed its source,
flags or outputs. Every compiler, assembler, linker and objdiff process was
terminal before the gate was released.

```text
OK _ZN10CCameraHud4showEv: 362 bytes at 0x2b4949 (compiled and linked)
OK _ZN10CSniperHud4showEv: 362 bytes at 0x2b8081 (compiled and linked)
```

Complete original object-symbol and linked-symbol hashes equal the retail
pins above. Real objdiff3.8.1 gives100% for each method in both raw and
linked comparisons. No relocation masking or projected object is used.
Only these two sized functions and their two text sections are emitted;
no helper, vtable, RTTI, dependency or data payload exists. Each section is
364 bytes due to two ordinary compiler-generated alignment bytes after the
362-byte symbol. Only the function extents earn724 bytes; no alignment-byte
retail equality or credit is asserted.

Source canonical LF SHA256: `6875aff3e6dfb199b371c925d354be27711da27e9302c9be1a567715ee454ea0`.
Original object SHA256: `0fb672f199f0f66eae8e911de76c559cf42dd13fda2ac58ee3d8fdaccd5b146f`.
Original linked ELF SHA256: `49fb26c856a4fc4998fac138a1914dc687678a527936248bcb125842baf42819`.
Zero relocations remain in both original artifacts. Retained candidate-1/
contains proposed-units.json, records.json, source-hashes.json, source
snapshot, comparison.json, complete-object-proof.json, objdiff-object.json,
objdiff-linked.json, terminal.json and the actual base/target files. Source
provenance and partial-class/isolated metadata ownership limits above remain
in force despite complete selected-byte matches.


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
