# AchievementManager::updateRule C3 compiler proof

This private checkpoint covers one 104-byte Miami Thumb function at 0x2cd139, symbol _ZN18AchievementManager10updateRuleEi. The original GCC object passed the full section and relocation audit. An original-address linked image and both Objdiff reports are pending. Match credit is zero.

The portable source is AchievementUpdateRule.cpp, SHA-256 909ffc789ed683199ffadb9fcebf8ba54b1c44db5aaa40019c40499f8b4bdfb2. The exact change from C1 is in candidate-3-proposal/c1-to-c3.patch. It keeps the pretested signed loop, samples the rule vector size once and reloads the mutable begin pointer after calls. Its inline unsigned size accessor models the known STLport operation. The saved count is converted back to signed int. The source assumes a valid rule index and well-formed, representable vector size. WCH supplies the equivalent rule-check loop, but Miami's vector layout uses a different record stride and different count representation. Reconcile this isolated class view with src/game/meta/AchievementRecorders.cpp before production ownership changes.

The root invoked GCC 4.4.0 once with -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale. GCC returned 0 with two internally recovered Cygwin child fork failures. The stdout and stackdump files are empty. The original 1,364-byte ARM EABI5 ET_REL object is third-c3-output/achievement-update-rule.o, SHA-256 6f7d7646cbaba07d44f74fae60869a1c248de3e4ea97d42fafbe22f6f2087bc0. The audit rehashed 258 frozen invocation inputs and all 11 actual output files. The corrected audit is actual-c3-audit-corrected.json. Its earlier receipt inadvertently serialized the latch mnemonic in the relocation list. The underlying object checks and all compiler outputs are preserved.

The function is the only nonempty allocated section. Its Thumb/data mapping is +0/+96, with the retail NOP at +94. The C3 object differs from C1 only at selected offsets +82 and +85, restoring the retail cmp r4, sl and blt to +60. It also retains the retail r8/sl roles at +26, +50 and +60, where C2 differed. This checks the emitted instructions. C3 pass dumps were not collected.

| Selected offset | Canonical original relocation | Implicit addend | Retail resolution |
| ---: | --- | ---: | --- |
| 30 | R_ARM_THM_CALL to AchievementManager::evaluateRule | -4 | Native Thumb 0x2ccc51 |
| 78 | R_ARM_THM_CALL to AchievementManager::checkAchievement | -4 | Native Thumb 0x2cd0f5 |
| 96 | R_ARM_BASE_PREL to _GLOBAL_OFFSET_TABLE_ | 78 | 0x3a6a3e, resolving origin 0x673b88 |
| 100 | R_ARM_GOT_BREL to AchievementManager::s_rules | 0 | 0x1bd8, selecting slot 0x675760 |

The 88 bytes outside these four relocation words exactly match retail. Eight raw differences are wholly inside the relocation words. The full 104-byte retail hash is f411b720613153e56feb625f6c5298c00fc3d2b0c20502f676318b992d764f31. The original s_rules is a four-byte global in writable NOBITS at 0xaa54a8. Its GOT slot has one anonymous R_ARM_RELATIVE and resolves the real pointer storage. The original load segment covers the storage as zero-fill beyond its file-backed range. The isolated normal-link proposal uses typed absolute metadata for that identity and allocates no duplicate storage.

## Original-address link proposal

c3-normal-link-proposal.json pins the exact original, freshly derived retail context, tool executables, seven NDK libraries in DT_NEEDED order, and all rendered inputs. The proposed command set reuses the two independently audited, unchanged C++ seed objects from the successful Statistics normal proof. Their source bytes exactly match a fresh render of the retail data and import order. Only the two zero-payload metadata objects are assembled for Achievement, with the selected function excluded from the declarations. Both actual helpers keep their typed Thumb identities. The single ordinary shared link uses -Bsymbolic and places the selected compiler section at 0x2cd138. The seed selectors use the same suffix-matching form as the successful Statistics replay. There is no generated filler or extra runtime storage.

The proposed validator must verify the exact untouched original object before any native command, validate all metadata definitions and absence of allocated payload, and require the final LINK map to attribute the entire 104-byte span to the original object without padding or a veneer contribution. It must independently verify executable file-backed LOAD coverage, exact original Thumb address, mapping, the complete function and literal bytes, both resolved calls and the GOT consumer chain. The full linked context must match the independently derived 14,000-byte GOT, 3,656-byte PLT, 3,497 GOT relocation records, 310 imports and 3,194 named global joins, with no relocation touching selected text. All output regions and environment, map, tool and terminal evidence must be preserved. The proposed private output directory is absent. An independent runner and validator review remains required before root execution.

Only after the full link proof, make separate section-relative diagnostic views of independently read retail bytes and linked bytes, each with its own 104-byte payload and +0/+96 mapping. Round-trip the views and keep both originals byte-identical. Run the actual pinned Objdiff CLI once on the raw compiler object and once on the separate linked view. Record both outcomes and streams. A raw parser rejection leaves the score null, even if the separate linked comparison succeeds. Linked scores are pending. The plan does not register a production profile or assign match credit.


## Preserved checkpoint

This source is retained under `nonmatching/meta` and is not a configured production unit. The corrected private audit is SHA-256 `f950c0ae25a23ce92305a24526730be2d0f44fd0a96a44642eedb1765e067dff`; independent actual review is `bb588c4efec38d35af2aa889786d6273f033f83f598cfdc2a109699a454958f3`. Private plan and native outputs remain local. Original-address linking, Objdiff and production verification are deferred; no match credit is granted.

The tracked source normalizes one CRLF to repository LF and removes one trailing blank line. Its raw SHA-256 is `3b0ccce0f9ec072bec460f8bd0d9e38405c85d16ece45b933fabc7ad00f52fdb`; the private input actually compiled remains `909ffc789ed683199ffadb9fcebf8ba54b1c44db5aaa40019c40499f8b4bdfb2`. This newline-only preservation change has not received a new compiler or linked-match claim.
