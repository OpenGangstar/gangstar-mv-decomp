# FPSCamera vertical-angle research

The reserved game method is `_ZN9FPSCamera16incVerticalAngleEf`, Thumb `0x353029`, complete 92 bytes. Fresh MCP instruction memory equals the pinned retail symbol. Its extent contains 82 instruction bytes, a natural two-byte c046 alignment instruction, and two four-byte literals 30.0f and minus 55.0f. Six direct ARM PLT calls use three independently validated full helper bindings. No effective relocation touches the retail symbol and no GOT, data, string or virtual caller profile is required.

The pinned WCH matched counterpart at 333db9 is 84 bytes and supplies a substantive ordinary source body. Miami's target operates on float 44, independently consumed by the already verified FPSCamera update and related constructor evidence. Actual Camera constructor and SceneCamera base-chain evidence establish the consumed primary prefix at 44 bytes. The source declares the angle as the next scalar in a partial FPSCamera derived view, without claiming the complete derived size or instantiating a class.

The actual comparisons are ordered IEEE operations, in source short-circuit order: positive delta then angle below 30; otherwise negative delta then angle above minus 55. An update adds delta in the first operand and old angle in the second. NaN in either comparison operand prevents a store. Both signs of zero delta prevent a store. This is a precondition on the old angle, not an after-add clamp: a large finite delta or infinity may overshoot the limits when its precondition passes. The source preserves these semantics with ordinary &&/|| and floating addition, without fast-math, bitcasts or explicit ABI-helper calls.

The fresh actual caller is FPSCamera::scroll, complete 472 bytes; its scalar delta call context is retained in caller-plt-mcp.json. Full target calls, callers, cross references, mappings and literal memory are in fresh-mcp.json. The ELF contains duplicate identical retail Thumb mapping symbols at the target start; they are retained as actual input metadata, not rewritten. Current production checks independently validate helper bytes, ARM PLT masks, decoded GOT/import identity and associated dynamic roles.

The three full helper pins are: fcmpgt at 27e838, 12 bytes, SHA256 f7128957d2aeabd6bf43c14b8d3390aed94be523f5dce6da91ddf4f1ca114c55, GOT 673d08; fcmplt at 27ebe0, 12 bytes, SHA256 f816cca4731647a7307ff3add873dd302ce5c988cad3906ba0bf0c5a0feb3753, GOT 673e40; fadd at 27efdc, 12 bytes, SHA256 427d9b6a027fd22e0e350612da3b7b4aef28db2a5146f843d9ccf98d4b7421aa, GOT 673f94. Complete records are in retail-proof.json and the inactive proposed-unit.json.

`src/game/core/FPSCameraVerticalAngle.cpp` retains the WCH game MIT notice path and altered Irrlicht vector notice. It uses standalone partial class declarations, actual observed primary fields and a nonvirtual selected method. Unconsumed virtual signatures remain provisional. The pinned WCH source/header/per-unit config SHA and Git blobs are retained under build/fps-camera-vertical-angle. WCH's GCC 4.2.1/EABI 4 settings are provenance, while the proposal uses the established Miami GCC 4.4 ARMv5TE Thumb PIC flags with xscale/no strict aliasing.

The first unchanged candidate uses the WCH boolean expression and independently confirmed Miami field layout. Its original object contains a sole 92-byte nonempty allocated section and sole sized GLOBAL/default Thumb definition, with six canonical direct-call relocations validated by the strict default verifier. No vtable, RTTI, helper body, or additional allocated data is emitted. Its mapping symbols in the selected section are Thumb 0 and data 84. The duplicate retail Thumb mapping symbols remain actual reference metadata; no mapping or instruction was repaired in the compiler object.

Ordinary normal-address linking reproduces all 92 selected retail bytes. Actual raw objdiff is 90.52631% with unresolved calls; actual normal-linked objdiff is 100%. All nine recorded tool commands and both objdiff commands terminate successfully with empty stderr and no retry. Original object SHA256 is 78f377638cbefdb00125c1b0f7c18c4a6551d88709d52fd0ea989205945e0c69; normal ELF SHA256 is fe3a38225bf66dc010f544909042a9932f88171ffc95ed574754d3537f0e2c33. The complete selected normal hash is 51d806445c56c70a797a668decda4acdeba6266d12f92af2fea83d18a5e4e144, equal to retail. Source SHA256 remains f3ad75650a57126fdea948272ef53a813555498fa54c1f76898a27b1fceb4894.

Original sections, definitions, roles, mappings, tool/version/source/input pins, command streams, untouched object/ELF files, full comparison and real per-function diagnostic outputs are retained in candidate-1. The compiler gate was released immediately after terminal proof. No second candidate is needed. The unit and database row remain inactive with zero current game credit pending coordinator integration and repository gates. Only the complete 92-byte selected function is proposed; internal literal bytes are already within that extent and no separate helper/type/metadata/data credit is claimed.

The larger FPSCamera::updateTouchInputs376 remains a separate research lead: its matched WCH 364-byte method is substantive, but fresh screening identifies a GOT-loaded input singleton and allocated list copy/destruction with cursor virtual ABI. It requires fresh exact storage/object-role/context evidence and an explicit separate registered profile; none of the existing Application, Camera or other caller modes is widened for it.


## Coordinator production integration

Fresh coordinator Ghidra MCP memory equals the complete pinned 92-byte retail
extent. Original six canonical calls, three full PLT identities, sole allocation
and public definition, consumed ABI and complete normal-image bytes passed
independent reviews. Root production live-retail verification and recorded replay
without retail input both reproduced original object SHA-256
`78f377638cbefdb00125c1b0f7c18c4a6551d88709d52fd0ea989205945e0c69`
and normal ELF SHA-256
`fe3a38225bf66dc010f544909042a9932f88171ffc95ed574754d3537f0e2c33`.
Root runs retain observed Cygwin diagnostics separately from the worker's
original command streams. Only the complete selected 92 bytes are eligible for
game-code credit; helpers, types, metadata and data receive none. Full recording,
repository, clean-clone and CI publication gates remain pending.


Coordinator validation completed: full 104-unit retail build passed, verifying
166 of 8,045 game functions and 14,208 of 918,742 code bytes. All 506 required
regression tests and repository/progress checks passed. Cygwin diagnostics
remain in the original logs. Clean-clone replay and CI publication are pending.
