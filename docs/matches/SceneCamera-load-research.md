# SceneCamera loading research

The reserved pending game method is `_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE`, Thumb `0x353ae1`, complete 84 bytes. Fresh actual MCP memory equals the pinned retail span and covers every instruction reference. Its four direct calls comprise native LevelObject::Load and three ARM PLT i2f conversions. One virtual call uses secondary slot 92 with a hidden 12-byte result pointer. No effective dynamic relocation touches the selected span, and no GOT, string or external data caller support is required. The proposed default verification unit is inactive and uncompiled.

Miami and WCH layouts differ. The pinned matched WCH 96-byte method calls LevelObject::Load using CGameFactory::getInstance, then assigns position and a three-int look target. Miami explicitly passes a null factory argument in r2 and converts source integers 80/84/88. It stores both the SceneCamera initial-look vector 120/124/128 and Camera lookAt 20/24/28. The source retains these differences rather than copying the WCH 28-byte base offset or 88-byte source field offset.

Fresh SceneCameraC1/C2 call CameraC2 at this, then TransformationC2 at this+44. The actual276-byte vtable at 6500f0 has primary address point 6500f8 and secondary address point 650134; the secondary header's offset-to-top is minus 44. Constructors store those exact address points at offsets 0 and 44. Secondary virtual92 is Transformation::GetPosition at 32fb19 and returns three scalar words from its own offsets 44/48/52 through r0/r1 hidden-result ABI. The selected Load call uses the secondary pointer this+44. Camera position is independently 8/12/16.

The consumed ordinary base layout is supported by actual field accesses, not invented padding. Camera has vptr 0, target 4, vectors 8 and 20, bytes 32/33, and constructor-cleared words 36/40, naturally ending at 44. LevelObject's constructor writes its prefix through unsigned-short 40 with natural 4-byte alignment. Transformation's actual getter/constructor evidence places position 44, quaternion 56, material ID 72 and triangle ID 74, naturally ending at 76. Thus Camera 44 plus Transformation 76 places the first selected SceneCamera vector at 120. The later constructor vectors 132 and 144 demonstrate that the partial selected declaration is not a claim about complete SceneCamera size. No class is instantiated and no synthetic vtable/body is provided.

The independently verified Miami GameObjectBasic reader and its fresh actual capture establish a 64-byte input prefix. SceneCamera::Read adds a byte 64, floats 68/72/76, and integer vector 80. The source uses ordinary derived record structures with these proven widths and natural alignment. The caller source/reference lifetime and pointer validity follow the retail routine; no new ownership or complete record semantics are asserted.

`src/game/core/SceneCameraLoad.cpp` uses ordinary multiple inheritance and a native qualified base call with factory 0. It copies the virtual position result, converts x/y/z in order, and assigns the two look vectors. Existing virtual prefixes and altered vector/quaternion storage excerpts remain isolated partial interfaces. Unconsumed signatures and complete class sizes are not installed into Ghidra or shared headers. The WCH game MIT notice is retained at `src/game/world/WCH-LICENSE.txt`; full altered Irrlicht notices remain in the source.

The precise two full helper bindings are in build/scene-camera-load/retail-proof.json: LevelObject::Load at 2a1ec9, 624 bytes, SHA256 4500131a263a95a749401f56b7589b1f099c07ea7e42962013b00e3805282ca6; and i2f PLT 27ed90, 12 bytes, SHA256 bc56a0bd5c90e58d50559c102482456a7cd2964f7df38c815523a31ecdf64929, GOT 673ed0. Current production retail binding validation independently checks both. Full fresh target/constructor/table/record/helper captures and pinned WCH source/header/config SHA/blob references are retained under build/scene-camera-load.

The first unchanged candidate uses the reviewed Miami GCC 4.4 Thumb/PIC baseline flags, xscale tuning and no strict aliasing. Its ordinary chain assignment reproduces the observed store schedule exactly. The original object has a sole 84-byte nonempty allocated section and sole sized GLOBAL/default Thumb definition, with four canonical direct call relocation roles independently validated by current default verification. No class metadata, additional data or helper body is emitted. The complete normal-linked method equals all 84 retail bytes. Actual per-function objdiff is 95.13158% for unresolved raw and 100% for normal linked.

Original object SHA256 is ec0aa7887cdc7233976be3f7fc1024bad86c197cf7e70730adb03380476ee4bd; normal ELF SHA256 is 3f8429de8dc7ddbf56c956824aefbbaff627dc17536693eb897471bce0e07978. Complete selected hash is 2284026ffeba27e43c29292c6abcc1685a3193923d07a123c1c15654059acbd4, equal to retail. Source SHA256 remains 6449cfbd08365fb8bbcfbaf11278f5025aa7e27a405045d9e4564a5a7731995d. Original sections, mapping symbols, definitions, roles, compiler/version/tool/input pins, command streams, untouched object/ELF and real raw/linked diagnostic outputs are retained in candidate-1.

All eight compiler/assembler/reference/linker commands and both objdiff commands terminated successfully. The single GCC invocation emitted 1216 characters of actual Cygwin heap/fork failure and internal retry diagnostics before succeeding; stderr and stackdump are preserved. There was no external retry or source change. The compiler gate was released immediately after terminal proof.

The unit and database proposal remain inactive with zero current credit pending coordinator integration and repository gates. Only the complete selected 84-byte method is proposed for code credit. Helper bodies, vtables, other storage, record/class declarations and dependencies receive no separate credit. No second candidate is needed.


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
