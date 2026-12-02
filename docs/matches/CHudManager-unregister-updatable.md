# HUD component update unregistration preparation

The confirmed pending game/hud sister target is
_ZN11CHudManager24unregUpdatableComponentsEv, GLOBAL/default
Thumb0x2b62c9/170 bytes, SHA-256
6eb4e8c02ebc40b73c8855c815c990db60dd81c73c5c7f56f0b5a9ab2ac6934d.
Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 has its unique same-symbol
matched game CHudManager.cpp counterpart168 bytes, SHA-256
b8ad0801078157ba39cefe19daf3c9558db6eb3bd22afc25bdbb1cdef4a8d36a.
The WCH source/header/config blobs were independently checked during the
registration sibling's preparation; hashes remain in that evidence directory.
The retained MIT notice is src/game/rendering/WCH-LICENSE.txt.

Fresh actual MCP captured the complete170-byte body/68 instructions, every
instruction's outgoing references, metadata, callers and all17 direct Thumb
calls. Memory equals the pinned ELF. There are no computed calls, selected
GOT/global loads, literal pools or overlapping effective dynamic relocations.
The default strict direct-call verifier fits this observed selected body;
helper internals receive no game-code or data credit.

It obtains Application::GetInstance once, then invokes UnRegisterForUpdate
sixteen times using the saved application pointer and independently loaded
interface pointers at this offsets156,160,164,168,172,180,188,176,192,136,
140,132,148,196,204,200, in that order. The selected sequence matches the
registration sibling's component order but calls the different helper.
There is no selected null check, pointer adjustment, component cache or
guessed semantic class conversion. The actual helper takes this in r0 and
IUpdatable* in r1 and has void C++ signature as in the pinned Application
header. The source's pointee is declaration-only.

Complete fresh helper captures establish GetInstance0x282409/20, SHA-256
ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7,
and UnRegisterForUpdate0x28555d/56, SHA-256
fae2f2ed63440a28b1e479c4accca45df83676b2c60d597da7e7be0405ed6f9d.
Existing default bindings pin those full Thumb bodies; no helper is emitted.
The source cannot inline the singleton's global load because its method is
only declared. Selected helper identity is never substituted based on a
similar name or equal source-level effect.

Both direct callers were freshly captured in full: disable0x2b654d/34 and
free0x2b6c0d/914. They establish actual call references without requiring their
large surrounding logic or dynamic resources to be reconstructed here.
The selected method has no virtual call or runtime-global context of its own.
Its partial class uses the same opaque spans and observed pointer fields as
the registration proposal, with no metadata definition, complete inheritance,
whole object extent, construction or shared-header/ODR compatibility claim.

Own source is src/game/hud/CHudManagerUnregUpdatable.cpp. Evidence under
build/hud-manager-unreg-updatable includes mcp.json, related-mcp.json,
elf-context.json, provenance.json, proposed-unit.json and read-only capture
drivers. Baseline settings match the existing GCC4.4.0/O2/Thumb ARMv5TE
PIC/xscale research convention, with no flag chosen to suppress metadata.
The first source candidate was verified under the explicit serialized
compiler gate. Normal coordinator integration remains separate; no data,
helper or completed-unit credit is assigned.

The unchanged first candidate compiled and linked normally at the fixed retail
address. Strict current-main validation accepts all seventeen complete
canonical R_ARM_THM_CALL roles and the actual two full Thumb helper identities.
Each original role has bytesfff7feff and implicit addend-4. Full linked170
bytes equal the pinned retail hash above; raw object symbol bytes differ at
the unresolved calls and are not claimed exact. Raw symbol SHA-256 is
8d5ab05a99c7af2b01d58cce093e1cb571b544a18fc3d8d4f64d6e301dd9ec7d.
Whole original object SHA-256 is
55985ec59a67735431de0efebfcc78b0ded3e7b67e3f1a52a6cf86b480f8e135;
whole normal linked ELF SHA-256 is
8bd4c633dac59c191d82b5a4b22570a82822910fc28dc1d6e8e1f17fc383cc55.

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
