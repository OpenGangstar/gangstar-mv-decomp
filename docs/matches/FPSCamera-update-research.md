# FPSCamera update research

The selected pending game function is `_ZN9FPSCamera6updateEf`, Thumb `0x3538b9`, complete 316 bytes. Fresh MCP memory equals the pinned retail symbol. The extent contains 308 instruction bytes and two four-byte literals: radians multiplier 0.017453292f and distance 300.0f. All 26 calls and instruction references were captured: 16 direct and 10 virtual. The current default verifier supports all ten independently validated helper bindings; no caller GOT, local string, switch table or imported-global dependency appears.

The pinned WCH `FPSCamera.cpp` counterpart is matched at `0x3344f5`, 324 bytes. Its quaternion rotation and vector expressions provide useful source leads. Miami has additional state and weapon filtering and obtains eye Z from the weapon. When byte 32 is false, Miami checks an observed CameraManager scalar at 76 against 0.75 and invokes Player primary virtual 56, which resolves to `Player::hide()`. The actual conditional Character-to-Player adjustment is minus 4, including the emitted null branch; the source uses ordinary static_cast, not absolute pointers or a fabricated offset-vtable body. The dynamic-type/null domain is no broader than the observed routine. Actual PlayerC1/CharacterC2 and pinned WCH PlayerTest/IMapTrackable support the partial multiple inheritance view without establishing a complete original class or RTTI layout.

When byte 32 is true, updateTouchInputs runs first. A null owner returns. Weapon virtual 316 is called twice when needed to accept weapon types 14 or 15; the repeated getter and getWeaponType calls are retained. The owner position's Z is replaced with the weapon's virtual 92 position Z. The owner node's virtual 56 transformation query remains observable even though its reference result is discarded. Right 100 and front 104 each return 12-byte values through hidden result pointers. A default quaternion (0,0,0,1) receives angle derived from float 44 and the right vector, normalizes, rotates front, and sets lookAt to the rotated vector times 300 plus the eye position. Miami does not call setPosition in this selected function. The incoming float is unused.

The node table's actual primary address point is table plus 28, not plus 8: its virtual 56 points to `ISceneNode::getAbsoluteTransformation`. This is a partial consumed interface, not a claim about the full inheritance of scene nodes. Player virtual 56 is independently `hide`; it must not be called showMesh based only on WCH prose. `FPSCamera::incVerticalAngle` separately confirms the float 44 access. CameraManager scalar 76 remains an observed scalar without an invented field identity.

`src/game/core/FPSCameraUpdate.cpp` is ordinary standalone C++ with partial virtual declarations. An actual undefined init declaration precedes update to isolate metadata emission; original TU order is unknown. Complete class sizes and unconsumed prototypes remain provisional. The original WCH game lead retains `src/game/world/WCH-LICENSE.txt`; altered Irrlicht vector/quaternion notices remain in the source. Pinned reference SHA/blob records and WCH per-unit GCC 4.2.1/EABI 4 flags are preserved for provenance; this proposal uses the reviewed Miami GCC 4.4 Thumb/PIC baseline with xscale and no strict aliasing.

Three bounded candidates were tested with identical per-unit flags and unchanged arithmetic/ABI declarations. Candidate 1 uses an early negative state return and yields 316 bytes with 266 normal byte differences. Candidate 2 uses positive state if/else but retains inner guard returns and yields 316 bytes with 268 differences. These outputs and source pins remain immutable in candidate-1 and candidate-2. Their runner stopped at strict verification failure before objdiff, so no diagnostic score is claimed for either.

Pure control-flow analysis found the same 88-byte stack frame and saved-register set in both. Retail places its active body before the common epilogue, with the manager/hide path afterward. Candidate 1 places the manager path first; candidate2 places the epilogue before the bulk vector body. Candidate 3 uses the ordinary nested positive condition `target && (weaponType == 14 || secondWeaponType == 15)` within the positive state arm. This preserves null short-circuit behavior, exact getter call order and all expressions while changing source control-flow structure. Both peer and coordinator reviewed this hypothesis before its exclusive compiler grant.

Candidate 3 reproduces the complete 316-byte normal-linked function exactly. The original compiler object contains a sole 316-byte nonempty allocated section and a sole sized GLOBAL/default Thumb function definition. All sixteen original canonical call relocations validate with the ten independent helper pins. No vtable, RTTI, helper body, or other allocated payload is emitted. The unresolved raw symbol remains different at call sites; actual objdiff reports 96.28571% raw and 100% normal linked. All nine tool commands terminated 0 with empty stderr, without retries. No output bytes were patched.

Original object SHA256 is 9e1984fa47767964a9b99c7c6292fac23be61d8f8ceda1d9a4fe37f12dab7a6c; normal ELF SHA256 is d08ff33d78f4146005c1c7acc767f34e1f21361953ca103362fade952475b0dc. The full selected normal hash is fd53989fa500f9bc6ea07cd47e589cae968dfd37bd8c69edbd18440ff6bf0075, equal to retail. Final source SHA256 is 3b9f87a54e1d1e09676721905a38365f236853234bb3da9901ef8b4692ff7221. Full original sections, definitions, mapping symbols, roles, source/tool/input pins, command streams, untouched object/ELF files, comparison and real per-function diagnostic reports are retained in candidate-3.

The proposed unit and database row are inactive pending coordinator integration and repository verification. Only the complete selected 316-byte function is proposed for code credit. Its internal 8-byte pool is already within that extent; helper bodies, external storage, class interfaces, metadata and dependencies receive zero separate credit. The compiler gate was released immediately after terminal proof, and no fourth candidate is needed.


## Coordinator production integration

Fresh coordinator Ghidra MCP memory equals the complete pinned 316-byte retail
extent. Independent original-object, sixteen canonical call roles, ten full
native/PLT bindings, sole allocation/public definition and complete normal-image
reviews passed. The coordinator independently compiled and linked the unchanged
source with retail input, then replayed the same production unit without retail.
Both reproduced original object SHA-256
`9e1984fa47767964a9b99c7c6292fac23be61d8f8ceda1d9a4fe37f12dab7a6c`
and normal ELF SHA-256
`d08ff33d78f4146005c1c7acc767f34e1f21361953ca103362fade952475b0dc`.
All selected bytes equal retail SHA-256
`fd53989fa500f9bc6ea07cd47e589cae968dfd37bd8c69edbd18440ff6bf0075`.

Root replay emitted internal Cygwin heap/fork retry warnings before successful
completion; these remain in `build/fps-camera-update-integration/live-replay.log`.
This is distinct from the worker's original nine successful commands with empty
captured stderr. No source or output patch was used. Only the selected 316 bytes
are eligible for credit. All helper, type, metadata and data credit remains zero.
The active unit is `fps-camera-update`; full recording, repository, clean-clone
and CI publication gates remain pending. Earlier failed candidates remain
historical uncredited evidence.


## Complete coordinator local gates

Full 100-unit retail recording and subsequent full retail rebuild passed.
All 459 required tests, repository and generated-progress checks passed.
The report contains 162 of 8,045 game functions and 13,224 of 918,742 code bytes
(1.44%), zero matched data and zero complete units. All 228 units retain all
8,045 actual classified function entries. The prior 99 records, 175 database
rows and eight context records remain unchanged. Source Git blob bytes equal
verified source bytes; staged review found no binaries or unrelated assembly.
Clean-clone and CI publication gates follow this local integration result.
