# CameraManager goToSide research

Selected `_ZN13CameraManager8goToSideEb`, Thumb0x350829/192, is pending game/core code, with complete retail SHA475be1eb466e5c50b9253a174848ad6d44c89d5b931431474d87bcd697cd17fc. Current root catalogue/database and ownership were checked; VehicleCamera::init356 is already verified and was excluded. Candidate2 is isolated-exact under the current default verifier and remains inactive pending root integration/gates.

Fresh live MCP captured full selected192 bytes, decompilation, calls/caller, every mapped instruction's outgoing references, native getter bodies, complete manager constructor344 and enterMode524. Original raw code is authoritative: Ghidra reports186 body bytes and89 mapped instructions; independent decoding accounts for188 code bytes/90 instructions, including natural compiler NOP at186, followed by the actual0.3f literal at188. Its outgoing references were separately queried. No body repair, source assembly or byte edits occurred.

Four direct calls use two4-byte native const-reference getters, Camera::getPosition and getLookAt; these return addresses at this+8 and this+20. These are pointer/reference returns, unlike LevelObject's nontrivial hidden-result vector ABI. Their complete retail hashes pass current strict binding validation with the full unit spec. Two computed calls consume Camera primary slots40/goToSide and12/enter. Complete Camera/VehicleCamera52-byte tables were freshly read and joined to original ELF identities. Ghidra memory contains loader-relocated code addresses (+0x10000) and resolved pure import stubs; raw table byte equality is not claimed. Selected function memory equals original retail exactly.

Pinned WCH commit69988911f45f44aa0abe5305ed57be7161e1d984 provides a real matched188-byte body and AnimatableType::begin source, plus headers and per-unit flags; all five source/blob pins are retained. Its CameraManager.cpp catalogue row is game/core/matched. The body is a source lead rather than an equality claim. Miami operates the camera pointer at manager8; constructor separately creates VehicleCamera at16. It snapshots position/lookAt, invokes current camera goToSide, resets position and target transitions to duration0.3, clears unnamed byte37, then invokes current camera enter. The last two operations and the active-pointer choice must not be lost by copying WCH's vehicleCamera expression.

Actual stores establish two52-byte transition views at40 and92: start/end/current three-word vectors, progress float at+36, mode at+40, bool at+44 and duration at+48. Semantics follow pinned begin source and actual initialization/stores, without claiming complete manager layout. The first progress location is manager76, separately observed by FPSCamera, but cross-function naming remains provisional. Unknown bytes36..39 remain explicit observed storage; byte37's purpose remains unnamed. Class interfaces are isolated partial views, with no complete ODR, RTTI, vtable or allocation-size claim.

First prepared source (retained in candidate1/source.cpp) SHA d32f390f309990340dd3e53e33d0232b42a93a21658430dbc1c92a7fe2c99b3e retains MIT reference and complete altered Irrlicht notice. Undefined real Camera::isOnWater precedes consumed virtual declarations; no metadata definition is intended. `build/camera-manager-side/unit-proposal.json` records full11 baseline flags and two exact helpers; no inherited cflags assumption. The current default strict code verifier appears sufficient: no caller GOT, external global, switch table, local string or effective dynamic relocation intersects the selected function.

Evidence remains under `build/camera-manager-side`: mcp.json, related-mcp.json, enter-mode-mcp.json, vtables-mcp.json, selection-proposal.json and eligibility-review.json. One initial data-table raw-equality assertion failed because Ghidra's loader relocates table entries; the original script is retained as capture_tables_raw_assertion.py, and the final capture records both representations explicitly. This describes the precompile evidence stage; the two authorized experiments and their actual results follow.

First authorized candidate compiled and linked at the correct192-byte extent, with one nonempty allocated section, one GLOBAL/default function, exactly four canonical REL10 calls to the two pinned getters and no class metadata. All nine actual tool commands returned0; command6 retains601 bytes of internal Cygwin diagnostics before success. No external retry occurred. Strict verification rejected the normal bytes; no success objdiff was run. Compiler gate was immediately released after terminalexit1.

Candidate1 source remains d32f390f309990340dd3e53e33d0232b42a93a21658430dbc1c92a7fe2c99b3e. Original object SHA337294aaedff72a137bda84ea5abf820c0775bb42d624c40e43db51021e66b41 and normalELF dc5c4ffca9594ea78c2fe75ca275556ffd42ceb0ee427a346d6e37ecfd49ea3c are preserved under build/camera-manager-side/candidate-1. Complete normal symbol SHA5f502323128b5af4ca25831af58e65074cff96fbcea6e6c6f545a3fd6ad19e1c differs from retail at six bytes, all within four instructions at offsets144,148,152,156. Retail writes second transition duration140 before bool136; this candidate schedules bool136 before duration140. Every other selected byte, all calls, complete literal and natural NOP match. Both ordinary stores remain present and correctly addressed. This is a measured store-order difference, not exactness or progress credit. No source change or second compile has occurred. near-comparison.json records the independent decoded difference; terminal/input/command/original-object evidence remains immutable.


Approved candidate2 changes only the shared ordinary begin helper to assign duration before interpolate. Both instantiations, actual field types, values, all vector operations, callers and flags remain unchanged. The two scalar fields are distinct and nonvolatile, with no intervening use/callback; actual from arguments are local snapshots and to values are already copied. No source instructions, volatile, per-call facade or output transformation is used. Candidate1/source and all artifacts were hash-verified before exact snapshot promotion; candidate-2-promotion.json retains those hashes.

Candidate2 source SHA ef965aafd1b3d68fadac8be3ce977141f404fd79ea9da4941a09d43f7850e5a0 reproduces the original complete192 bytes after normal linking. Original object90501beb24e2eaa94cc10a1b38a249f274a166df480e3d3f7f58e383af083e75 and normalELF efcfd69db28fc80b721347578c7ea883e9fae78fc931ec7a01ea34990430f820 are immutable. Strict original proof confirms one192-byte allocated section and one GLOBAL/default Thumb function, four canonicalREL10 at18/30/58/104, $t0/$d188 and no helper/vtable/RTTI allocation. No section tail exists outside the192-byte extent; naturalNOP186 and literal188 are part of the selected code symbol. The normal output has no relocations. Its symbol hash equals full retail475be1eb466e5c50b9253a174848ad6d44c89d5b931431474d87bcd697cd17fc.

Actual objdiff reports from original artifacts are raw99.78022% and normal100%. Raw symbol hash0064d735120d41f986e09d4c8dc9fbca568952ac134f57371d693ab02b3ccb61 remains unresolved and is not byte-exact retail code. All nine compiler/binutils commands and both objdiff commands returned0; command6 preserves1210 bytes of actual internal Cygwin fork diagnostics before success, with no external retry. Full source/retail/tool/current-root-module input snapshots were rechecked after commands and final proof. Compiler gate was released immediately at terminalexit0. Original source/command/metadata/normal/object/target/objdiff files are retained under candidate-2; no helper, transition class, metadata or data credit is claimed. Root registration, independent output review and full project publication gates remain pending.


## Coordinator production integration

The coordinator independently checked fresh complete Ghidra MCP memory against
the pinned retail extent, the complete original call roles and helper identities,
sole allocated code/public definition, and complete normal-linked retail bytes.
Independent production live-retail verification and recorded replay without
retail input reproduced the reviewed original object and normal-image hashes.
Per-unit proof records and original command logs are retained locally under
`build/scene-camera-load-integration/` and
`build/camera-manager-go-to-side-integration/` respectively. Root runs retain
observed internal Cygwin warnings separately from each worker's original logs;
no warning-free claim is inferred from successful terminal status.

The selected methods are now registered. Only their complete selected extents
are eligible for game-code credit; native helpers, partial types, metadata and
data receive none. Full recording, repository, clean-clone and CI publication
gates remain pending. Earlier nonmatching candidates remain uncredited history.


## Complete coordinator local gates

Full 102-unit retail recording and subsequent full retail rebuild passed.
All 459 required tests, repository/progress checks and staged review passed.
The report contains 164 of 8,045 game functions and 13,500 of 918,742 code bytes
(1.47%), with zero matched data and zero complete units. All 228 report units
retain all 8,045 actual function entries. The previous 100 unit records, 176
database rows and eight context records are preserved. Source Git blobs equal
verified bytes; no assembly or binary payloads are staged. Ghidra annotations
were written and read back. Clean-clone and CI publication gates follow.
