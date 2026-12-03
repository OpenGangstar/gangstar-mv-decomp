# Vehicle velocity direction

`Vehicle::getVelDirec()` (`_ZN7Vehicle11getVelDirecEv`), Thumb `0x34d069`, is a complete 204-byte game/vehicles selection. Its original compiler object and an ordinary link at the original address have now been verified. The full normal 204 bytes equal the pinned retail span. The coordinator subsequently reproduced the same original3df4 and normal5efe hashes in fresh production live and retail-free replay builds, both terminal0. This submission remains inactive until registration and repository gates; current submitted game, dependency and data credit are zero.

The final source is `src/game/vehicles/VehicleVelocityDirection.cpp`, SHA-256 `4688db4a79269bcd86700982243cdb1f0b16ae2942c8fe2608141c845c564ad0`, Git blob `90287a8f5e8e6a1e99a2f3d4a8d652a6b3979663`. Final inactive unit, database and verification proposals are in `build/vehicle-velocity-direction/final-proposal/`. They are separate from the frozen experiment inputs. No worker compiler or shared production tool edits were required for this finalization; the coordinator executed the authorized probes and diagnostic link.

## Actual verification

Final original object SHA-256 is `3df4ab293b0a584e7a74fee99c6998c05b2fd7bfba54dfba012a07ec6e6479c0`. It is ELF32 ARM EABI5, with one sized public function definition, one 204-byte allocated text payload, sixteen canonical R_ARM_THM_CALL relocations and no emitted class metadata or other allocated payload. All 140 nonrelocation bytes equal retail. Original object selected-byte SHA-256 is `124283796b257ac851cdb03b91dc7ae1d9a8f3ca1581634789dc4bb5d89ac6da`. Its original mappings and complete relocation metadata remain in `candidate-5/original-object-proof.json` beside the untouched object and input/command/stream records.

The normal ELF SHA-256 is `5efe18f971b40103f08ea842e280c697aaa103f1cd8a71433b406d2ada30a570`. Its complete selected span equals retail SHA-256 `dc10b7bf75c59764bce6cddc15616ab4b6c80cce919d892402a0e30ff5b7a8df`, with no effective output relocations. Actual objdiff scores are 89.35294% for the original unresolved object and 100% for the normal output, on both sides of each selected-symbol comparison. These are different comparisons; raw unresolved calls are not claimed byte-identical. Coordinator artifacts are retained under the main repository `build/vv-normal/`, including six successful GNU commands, two actual objdiff terminal records, original outputs and immutable input checks. The diagnostic driver is `build/run_vehicle_direction_normal.py`; it does not recompile or patch the original object.

The selected retail extent contains 198 executable bytes, a natural two-byte `c046` alignment instruction and one four-byte threshold literal. All 204 bytes are compared. The original fresh MCP capture contains 83 body instruction references; the additive `related-mcp.json` accounts for all 84 independently decoded starts including alignment. The compiler emits this alignment naturally; no source padding was added.

## Pinned source and experiment history

Six committed reference files are pinned by commit `69988911f45f44aa0abe5305ed57be7161e1d984`, Git blob and byte SHA-256 in `wch-source-pins.json`: Vehicle.cpp, Vehicle.h, LevelObject.h, Physics.h, Vector3.h and the Vehicle cleanup unit configuration. Their working bytes were independently checked against those Git objects. Game source attribution resolves to `src/game/world/WCH-LICENSE.txt`; the altered Irrlicht three-component value excerpt retains its original notice in the final source. WCH's cleanup unit uses GCC4.2.1 and a broader flag list, so it is a per-unit source/configuration lead, not proof of Miami's original compiler settings. The measured final unit uses the established eleven GCC4.4 Thumb flags, including xscale tuning and no-strict-aliasing.

Three source revisions were compiled. Source875a, after correcting unused virtual slot60 to the actual integer return ABI, produced original object7ac74 with six nonrelocation byte differences. Source3e85 expressed the observed Y-before-X velocity sampling and native Y-product operand order, producing object8697 with four remaining differences. A dump-only recompile of unchanged3e85 reproduced the entire object identically. Its pass trace showed ordinary float multiplication operand canonicalization after scalar helper inlining. One policy counterfactual added only `-fno-tree-copy-prop`; it produced the same8697 object and provided no improvement. The final unit does not retain that policy flag.

The actual pinned WCH Vehicle.cpp already declares the real `__aeabi_fmul(float,float)` import with its const attribute and calls it explicitly for X and Y products. Restoring these real source calls, while retaining Miami's independently observed Y argument order, produced final source4688 and exact object3df4/normal5efe. These are real existing compiler-runtime dependencies with independently verified PLT bindings, not synthetic wrappers, absolute function-pointer facades or new credited engine functions. Z remains ordinary multiplication, with unchanged arithmetic grouping and comparisons.

The earlier5b219 preparation and ba8ea typed b2Vec2 snapshot hypothesis were never compiled. The latter remains an archived uncompiled source-fidelity proposal. Thus there were three compiled source revisions, one additional unsuccessful policy experiment and one additional identical dump-only recompile. All sources, original objects, frozen input ledgers, dump artifacts and command streams remain retained. No false fourth source-result claim or seventh-style open-ended search is implied by directory numbering.

## ABI, storage and arithmetic scope

The enabled helper is the complete eight-byte `LevelObject::isEnabled() const`, returning the low flag bit from the observed ushort at offset4. Disabled objects return0 without accessing physics storage. The enabled path reads a body pointer at Vehicle+592, independently corroborated by the actual body getter and constructor initialization. The consumed velocity floats are body+64 and+68. Pinned Physics.h identifies this contiguous pair as Box2D linear velocity. The final source uses observed scalar-address views rather than inventing a complete Vehicle or body declaration, padding, engine implementation or object extent.

The actual complete 424-byte Vehicle vtable begins at `0x64fe30`, primary address point `0x64fe38`. Slot104 resolves to complete38-byte native `LevelObject::GetFront() const`, Thumb `0x29f835`. The consumed return is a twelve-byte vector, with hidden result storage in r0 and the object in r1. The source declares only the observed primary virtual prefix through that slot. Unconsumed return declarations, complete class identity/size and composition with other partial recovered views remain qualified; no shared-header or ODR completeness is claimed. No vtable or RTTI body is emitted by the selected translation unit.

Sixteen direct calls comprise enabled, five float multiplies, four additions, float-to-double conversion, double sqrt, double-to-float conversion, two ordered greater-than comparisons and one equality comparison. The eight full dependencies include the native helper and seven ARM PLT imports. Their twelve-byte PLT hashes, decoded GOT slots and dynamic import identities pass the current strict binding validator. The caller itself needs no GOT-relative global, string, new context profile or external allocated data. Dependencies and third-party arithmetic implementations earn zero bytes.

The enabled path samples Y then X before observable GetFront, caches all three returned components, retains the positive-zero third component in float squared length, converts to double for sqrt and narrows back to float before comparison with 0.00001f. Above that threshold it evaluates the ordered dot-product expression with frontZ multiplied by zero. Equality is tested before ordered greater-than, yielding2 for either signed zero,1 for positive alignment and3 for negative or unordered alignment. Unordered or insufficient length returns0. Zero-valued vector terms and double precision transitions are retained rather than algebraically dropped.

The actual gear-shift caller compares the returned integer with3 and stores observed gear value minus one. This supports an integer classification return without asserting an original enum or complete higher-level movement semantics. Fresh full gear-shift, Vehicle::Update(int) and HUD caller context is retained. None of those unselected functions or their runtime behavior is credited by this submission.


## Coordinator integration

Independent coordinator production live-retail recompilation and retail-free
replay reproduce the original object and complete normal ELF hashes above.
The source is copied byte-for-byte, with the reviewed baseline compiler settings.
Ghidra MCP annotation write/readback is confirmed. Full108-unit recording passes
at170 functions /15,262 code bytes. All prior106 settings and evidence groups,
184 DB rows and nine caller contexts remain unchanged. The first506-test run
failed only on a fixture compiler terminal Cygwin vfork error; the original log
is retained and an unchanged full506-test retry passed. Repository/progress
checks passed. Full retail build, clean-clone and CI publication gates follow.


Full108-unit retail build passed, confirming170 of8,045 game functions and
15,262 of918,742 code bytes. All506 required tests passed on the documented
unchanged retry, with repository/progress and independent integration reviews.
Clean-clone and exact-head CI publication gates remain pending.
