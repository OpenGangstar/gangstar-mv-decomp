# Walking HUD hide preparation

The selected game/hud function is CWalkingHud::hide, mangled
_ZN11CWalkingHud4hideEv, GLOBAL/default Thumb0x2b7d31/200 bytes, SHA-256
f9fad82bec885e0e74cabb24eebeae55ed639b73be716411831d992d9bb97a54.
The first ordinary-source candidate compiled and linked exactly across all200
bytes. Vtable, helper and data bytes receive no credit. Coordinator integration
and independent full-project verification remain separate gates.

Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 contains the unique same-symbol
matched game CWalkingHud.cpp counterpart,182 bytes with SHA-256
f700b668f6d952ca6e39dd34254c7f984508b4ce2f55511e5a8cb4e3bb6c58a1.
The comparison is a unique symbol relationship, not byte equality. The source
provides the straight-line hide pattern; Miami offsets and additional calls
come from its own instructions. Its source/config/header were read before
reconstruction. WCH uses GCC4.2.1 Thumb ARMv5TE PIC/O2/xscale with additional
recorded flags. Initial Miami flags use the established GCC4.4.0 baseline;
original compiler settings are not proved. The retained WCH MIT notice is in
src/game/rendering/WCH-LICENSE.txt.

Own fresh actual MCP captured all200 bytes and100 instructions, every
instruction's outgoing references, function metadata, incoming references and
all17 computed call sites. Memory equals the pinned retail ELF. There are no
direct calls, data literals, dynamic relocation overlaps or skipped bytes in
the complete selected body. No direct caller is reported; the actual
CWalkingHud vtable supplies its virtual reference. This absence of direct
callers does not mean the method is unused.

The first store clears the visible byte at this+4. Every child call then
reloads the manager pointer from this+16, obtains one child pointer, and invokes
its primary-vtable slot12. Manager offsets in exact call order are40,72,108,
112,76,80,156,160,164,168,172,180,188,208,176,192,124. There are no null checks
or conditionals. The source preserves all17 calls and reload semantics.
WCH's manager pointer at12 and fifteen hide calls cannot be copied unchanged.
Component semantic names are deliberately left unresolved.

Fresh related captures cover the complete48-byte walking constructor and
390-byte show sibling. The constructor explicitly writes visible4,
manager16 and words8/12. Actual walking vtable0x642f80/32 has show/hide as
the first two address-point entries; the latter points at the selected Thumb
entry through R_ARM_RELATIVE. The IHud table0x642ee8/32 corroborates the
non-destructor initial show/hide prefix. Actual HudElement table0x6434f8/124
provides destructor entries at0/4, update(double) at8 and hide at12. Its
complete hide0x2b82e1/16 and show0x2b82f1/10 were freshly captured. The
source's child declaration models that observed prefix; no destructor, update,
helper or vtable definition is emitted by the source itself.

src/game/hud/CWalkingHudHide.cpp contains only ordinary C++ for the selected
method, a declaration-only dispatch prefix, opaque bytes and observed pointer
fields. The CWalkingHud show declaration occupies the preceding virtual slot;
there is no reconstructed constructor or full inheritance model. Manager
storage ends at the last observed pointer212, not a claimed complete object
extent. Opaque spans are offset observations rather than recovered members.
The standalone partial declarations have the same research/ODR limitations as
other isolated units; they are not an approved shared runtime header.

Own evidence lives in build/walking-hud-hide: mcp.json, related-mcp.json,
vtable-mcp.json, elf-context.json and provenance.json. The capture scripts are
read-only and use the real MCP endpoint. proposed-unit.json records a single
code symbol with no function/global bindings. No unsupported GOT, PLT or BSS
context is required by the observed body. Compiler verification was performed after the coordinator granted the
serialized gate, using current main verification tools without modifications.

The first compiler invocation produced no object because Cygwin exhausted its
fork retries. An exact unchanged repeat succeeded; no source or flag variant
was introduced. The isolated config uses O2/Thumb ARMv5TE PIC/xscale, function
and data sections, disabled exceptions/unwind tables, with GCC4.4.0. The
existing show declaration precedes hide as established by the actual table;
this keeps the class key function undefined in this unit and avoids vtable/RTTI
emission without a compiler flag workaround. The original object has no
relocations, no other public definitions and no nonzero allocated payload
beyond the200-byte selected function; generic .text/.data/.bss are empty.

Current main build.retail_records and build.verify independently verified full
raw object and normal fixed-retail-address linked bytes. Both complete symbol
hashes equal the pinned retail hash above. Whole original object SHA-256 is
729aca831413da0e46b725783783598b00141a3be2ba723d6a4c26dc1232ad5d;
whole original linked ELF SHA-256 is
5cdf61473160bde428c628265aabd312ca5742e41a4bc66ac453887cc921c2c1.
Both actual objdiff3.8.1 reports show100% for the full200-byte selected symbol,
comparing the original object and original linked ELF separately with the
independently generated retail reference. No diagnostic view or rewritten
output was used. Evidence and original artifacts are in candidate-1 under the
local evidence directory: evidence.json, config.json, actual-byte-report.json,
objdiff-object.json, objdiff-linked.json and base/target files. The full200
bytes include no uncredited alignment tail. Compiler and report processes are
terminal and the serialized gate has been released. Partial class/type and
unknown component-identity limits still apply; exact isolated code does not
recover a complete runtime header or test this UI flow in the running game.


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
