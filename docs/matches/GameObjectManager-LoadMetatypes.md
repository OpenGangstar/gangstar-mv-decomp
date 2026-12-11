# GameObjectManager::LoadMetatypes

The isolated Miami reconstruction reproduces all 316 linked bytes at the original Thumb symbol 0x29e3a9, covering [0x29e3a8, 0x29e4e4). The selected span SHA-256 is 3ab874a393b5f2afff0e67ebd6fd0fed47f727f8db6e36af7c38d2f9a3271930. Its mappings identify 276 instruction bytes and ten four-byte literal words. The separate 88-byte compiler string section is verification context with zero stored-data credit. [C++ source](../../src/game/world/GameObjectManagerLoadMetatypes.cpp)

## Source and ABI

The source adapts src/game/world/GameObjectManager.cpp, lines 442–454, at WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984. The WCH source blob is 23a67980a6a2891b61d084ec7d0c060f089c1ad1. Its matching source and independently compared linked and retail spans cover all 276 bytes at WCH Thumb 0x315b4d. The WCH span SHA-256 is eddaab77acec139b184cd1d89bc9a690e264a9dc0a9413a69f424f879f93d183. [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

Miami uses endian mode 0 and calls CustomAlloc with the exact allocator source tag, lines 419, 420 and 424, and category 2. It stores the signed count, pointer array and size array at manager offsets 0x408, 0x40c and 0x410. The loop reads each size, allocates the record, and loads its payload. WCH uses endian mode 1 and operator new[]. WCH puts its count and arrays at 0x40c, 0x410 and 0x414. The allocation macro and category spelling, complete manager layout, and original unwind settings remain provisional.

The Miami stack reserves 0x44c bytes below saved registers, with the wrapper at sp+0x14, resource stream at sp+0x24 and saved guard at sp+0x444. The inline wrapper cleanup restores the base Stream address point before ResStream destruction. The direct DataStream::Read dependency dispatches through its wrapped stream's Read slot at vtable address-point +0x0c. Constructor C1 and C2 are both direct callers of this loader. The focused source uses local declarations for the consumed structures and stream ABI. [Stream ABI research](../STREAM-DATASTREAM-ABI.md)

## Retail evidence and compiler comparison

The retained Ghidra MCP archive has 404 responses and SHA-256 1407f0d78d88b8ee0dcb2ded4811da020c01d0f2254d84416c367ea87aed5baa. Its initial and final identities match the pinned Miami ELF and 0x10000 analysis base. The full selected memory read, every decoded instruction, the exact call destinations, strings, and stream vtable bindings were checked against the independent ELF reader. The prior WCH linked artifact independently reproduces its full extent using its original source. The active Ghidra program serves Miami.

The exact LF source SHA-256 is fc1dfa03bd5101c96d615c994714a3191d4c65a5cdaf731ddfb5680d6f1f3b21. GCC 4.4.0 produced the original 2,036-byte object at SHA-256 fae18801fe7e43d9762272c918964648f3786c3d647031f8fd22f32e82c6ecd3. The Windows compiler run recovered a Cygwin heap error 487 and returned zero. The compiler object independently matched all 256 fixed bytes and all expected original relocation identities. The sole two allocated inputs are its function section and its compiler-generated mergeable string section.

| Selected offsets | Original REL type | Verified role |
| --- | --- | --- |
| 54, 68, 74, 100, 120, 158, 190, 210, 234 | R_ARM_THM_CALL | Nine calls to six typed absolute Thumb dependencies |
| 272 | R_ARM_THM_CALL | Immediate interwork to ARM __stack_chk_fail PLT at 0x27e850 and its JUMP_SLOT at 0x673d10 |
| 276 | R_ARM_BASE_PREL | GOT origin 0x673b88, implicit addend 254 |
| 280 | R_ARM_GOT_BREL | Runtime __stack_chk_guard GLOB_DAT at 0x676a50 |
| 292, 296 | R_ARM_GOTOFF32 | Pool labels at 0x5b925c and 0x5b9270 with implicit addends zero |
| 308 | R_ARM_GOT_BREL | _ZTV6Stream RELATIVE slot at 0x675ed0 with target 0x651610 |

The normal-link plan accounts for the exact anonymous dynamic symbol row that describes the selected executable section. Two prior verified normal links with separate string sections establish that the pool needs no extra anonymous dynamic symbol. The V3 private verifier stopped at the first defined helper because the general function lookup filters to ordinary file-backed sections. Both symbol tables already contained the correct typed SHN_ABS dependencies. The independent V4 audit resolved these explicitly and verified the untouched ELF and map from the original single assembler and linker invocations.

The full private linked image is 4,419,625 bytes at SHA-256 317b1be0605abd226c5b2ccdb3d1578db54a93ab9b3f5f3b1c8b797e0e10698d. The original map SHA-256 is a55d91a9aa76ed0e25b6832782d273d270b1598ff8d7dc1823f249ae9036c98c. The map attributes both selected inputs solely to the original compiler object. The verifier checks all eight program headers, all bytes in six file-backed LOADs, the complete GOT and PLT, 3,497 dynamic relocations, 310 imports, and 3,194 named GOT joins. The filename and allocator tag are laid out in the compiler's .rodata.str1.4 with their terminators and three padding bytes. The normal ELF retains all 88 bytes at 0x5b925c in a dedicated PF_R LOAD. Their SHA-256 is 6a4176b793609ec14fc6200ba80a684f1b2d821dd5498df14465e7f2ff70a0f1. [Portable verification record](../../config/android-arm-load-metatypes-context.json)

## Objdiff

The actual raw Objdiff 3.8.1 command returned exit 1 with Unsupported ARM implicit relocation 25. No report was emitted and both raw scores are null. The actual official linked-symbol view and stock retail view preserve all 316 selected bytes and their mappings. The linked report scores 100% on each side, covers all 128 instructions and all ten retail literal words, and has SHA-256 6e99bb07e8ce7a8f89d94e95d503b6976fc0335613b611b91bd368769bcb9203. The independently audited diagnostic is limited to the selected code. The view follows the confirmed full-image Objdiff backend issue on the positional spawnNPC image with the same nonzero writable GOT section class. No full-image Objdiff invocation was attempted for LoadMetatypes.

## Local production verification

The 161-unit retail record and rebuild both passed. The record verified the selected 316-byte body and the separate 88-byte read-only string pool. The pool earns zero stored-data credit.
The complete 2,036-byte compiler object and 4,419,625-byte normal ELF equal their independently verified private counterparts. Their SHA-256 values are `fae18801fe7e43d9762272c918964648f3786c3d647031f8fd22f32e82c6ecd3` and `317b1be0605abd226c5b2ccdb3d1578db54a93ab9b3f5f3b1c8b797e0e10698d`, respectively.

The record and rebuild produced the same report, SHA-256 `bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`. Retail-free replay forbade retail-file access, verified all four functions in 31 successful calls, and reproduced this unit's complete compiler object and normal ELF. The full suite passed 698 tests. Clean-clone verification and exact-commit CI remain pending. See the [world reuse checkpoint](../MATCHES.md#world-reuse-production-checkpoint) for the receipts.
