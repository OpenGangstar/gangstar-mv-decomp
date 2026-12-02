# HUD component update registration preparation

The reserved pending game/hud target is
_ZN11CHudManager22regUpdatableComponentsEv, GLOBAL/default
Thumb0x2b6375/170 bytes, SHA-256
0d8cc68783f924a9db81957e817fa86c79932518dd75b9a9ea47c32206d7d062.
Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 has a unique same-symbol
matched game CHudManager.cpp counterpart168 bytes, SHA-256
de0b07d7f5e4d703c5c7e0ce459c0c34d27a0abb8c127fb2d1f8f585e50a2881.
Its ordinary algorithm is reused as a lead; every Miami pointer offset and
callee identity is independently established. The WCH source, manager/header,
Application header and matching config were checked against pinned git blobs.
Their hashes are retained in wch-source-pins.json. The retained MIT notice is
src/game/rendering/WCH-LICENSE.txt.

Fresh actual MCP captured the complete170-byte body/68 instructions, every
instruction's outgoing references, callers, callees and metadata. Actual
memory equals the pinned ELF. All17 calls are ordinary direct Thumb calls;
there are no computed calls, selected GOT/global loads, literal pools or
effective dynamic relocations. The source uses no virtual declaration,
metadata suppression flag, helper implementation or absolute call cast.

The method obtains Application::GetInstance once and preserves that returned
pointer. It then calls Application::RegisterForUpdate sixteen times, reading
interface pointers from this at offsets156,160,164,168,172,180,188,176,192,
136,140,132,148,196,204,200 in that exact order. There is no selected null
check or pointer adjustment. The source retains individual accesses and calls;
it neither caches the component set nor assigns unproved semantic component
types. IUpdatable is only a declaration of the pointer type appearing in the
actual helper's mangled signature. Input this is in r0; each register call
passes the saved application pointer in r0 and loaded component pointer in r1.

Both actual full dependencies were freshly captured before source:
_ZN11Application11GetInstanceEv, Thumb0x282409/20, SHA-256
ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7;
and _ZN11Application17RegisterForUpdateEP10IUpdatable,
Thumb0x2855c1/56, SHA-256
0e54e4ce8f8fba77a37a15e07c154b25cee2f3d2d8207c039967d949656e9c4a.
The exact second helper hash is machine-recorded in elf-context.json and the
proposed unit; no helper bytes are generated or credited. Existing strict
direct-call bindings support calling the complete pinned singleton body even
though that helper internally uses its separately proved global context.
No singleton/global body is inlined into this selected source.

The direct caller CHudManager::enable was freshly captured in full28 bytes.
It calls drawable registration, then this selected method, then conditionally
cleans the minimap pointer at156. That independently confirms the initial
selected pointer location; other semantic labels remain provisional. No full
manager constructor, class extent or inheritance is claimed from this caller.
The proposed class contains only opaque spans and observed interface pointers,
ending after the observed204 pointer. It is an isolated ABI view, not an
allocation-ready or ODR-complete shared runtime header.

Own source is src/game/hud/CHudManagerRegUpdatable.cpp. The evidence directory
build/hud-manager-reg-updatable holds mcp.json, related-mcp.json,
elf-context.json, provenance.json, wch-source-pins.json and read-only capture
drivers. proposed-unit.json declares only this code symbol and two complete
direct helper pins. The initial flags are the established GCC4.4.0/O2/Thumb
ARMv5TE PIC/xscale baseline; WCH's GCC4.2.1 flags are reference provenance,
not proof of original Miami settings. The first source candidate was verified under the explicit serialized
compiler gate. Coordinator integration remains a separate gate; helper/data
and complete-unit credit are not assigned.

The unchanged first candidate compiled and linked normally at the fixed retail
address. Strict current-main validation accepts all seventeen complete
canonical R_ARM_THM_CALL roles and the actual two full Thumb helper identities.
Each original role has bytesfff7feff and implicit addend-4. Full linked170
bytes equal the pinned retail hash above; raw object symbol bytes differ at
the unresolved calls and are not claimed exact. Raw symbol SHA-256 is
8d5ab05a99c7af2b01d58cce093e1cb571b544a18fc3d8d4f64d6e301dd9ec7d.
Whole original object SHA-256 is
668227ba17b4da0837b0f1ca63092c7bd79b8ad4a873f00cabe4471222baf7e4;
whole normal linked ELF SHA-256 is
8fb278a98b3558afdbab61f22fd3895f07f658bff049bf7a842eda05a9dc5ea2.

Real objdiff3.8.1 reports98.75% for the original object and100% for the
original linked ELF against independently prepared original-retail reference
artifacts. No output patch, diagnostic view or masking is used. The object
has only one public definition, the selected170-byte method, and only one
nonempty allocated section172 bytes. Its natural trailingc046 alignment
bytes are outside the selected extent and earn no credit. Generic text/data/
BSS sections are empty; no vtable, RTTI, helper or global body is emitted.
Linked helper bindings are typed Thumb absolute declarations of size0 and
allocate no bytes.

Combined evidence is build/hud-manager-update-pair/candidate-1: config.json,
evidence.json, complete-pair-proof.json, per-unit objdiff-object/linked reports,
source snapshots and original base/target artifacts. complete-pair-proof.json
is the authoritative exhaustive two-unit inventory; the earlier
actual-byte-report.json contains only the last unit due to an isolated
reporting-loop overwrite, corrected in the reusable local harness. This
reporting issue did not affect verification or any original output. All
compiler/linker/objdiff processes terminated successfully, including internal
Cygwin fork retries; no manual source/flag variant was required. The compiler
gate is released. Isolated byte proof does not establish a complete manager
class or runtime UI behavior.


Coordinator production record verifies both new callers among
141/8,045 functions and 7,414/918,742 code bytes. All 139 earlier matches
remain verified; game-data and complete-unit credit remain zero. Confirmed
call order, pointer offsets and ABI facts were appended through live MCP
and read back. Full rebuild, regression and publication gates are recorded
separately when completed.
