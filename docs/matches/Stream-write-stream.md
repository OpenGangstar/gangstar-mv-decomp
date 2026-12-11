# Stream::Write(Stream&, int)

Miami's Thumb symbol is at `0x36a09d`. The complete 160-byte extent runs from `0x36a09c` through `0x36a13b`, including the alignment instruction at +138 and five compiler-owned literal words starting at +140. The full retail body has SHA-256 `22b7065ef2eefed8531b73586647c7bf9a1ac57988d1b8ba6a0e9d34a876a6c4`. The pinned Miami ELF and fresh Ghidra image agree across the whole extent at load bias `0x10000`. The section, game attribution and matching assembly listing are indexed under persistence.

## Source and observed behavior

The [isolated C++ source](../../src/game/persistence/StreamWriteStream.cpp) adapts the matched WCH implementation from `src/game/persistence/Stream.cpp` lines 34–44 at `69988911f45f44aa0abe5305ed57be7161e1d984`. The WCH normal link and retail agree across its separate 148-byte selection at Thumb `0x34f039` with SHA-256 `aa7cff8e7899202db452023a80db861facb123673de8add5caf9c96e9877d451`. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies.

For each nonzero remaining size, the method chooses a chunk of at most 1024 bytes, calls the source stream's read operation with a local buffer, calls the destination stream's write operation, then subtracts the requested chunk. The return registers from both virtual calls are ignored. The observed vtable offsets are +12 for Read at function +80 and +16 for Write at +94. The compiler reserves 0x40c bytes after 36 bytes of register saves. The 1024-byte transfer buffer starts at final sp+4, and the saved guard is at final sp+0x404. The routine is modeled with the ordinary void return from WCH. The Miami machine code does not establish the complete Stream class, unrelated virtual signatures or a return enum for either called virtual operation. The signed argument is preserved. A valid transfer supplies a nonnegative byte count and readable and writable stream endpoints.

## Compiler and normal link

Use the flags in the configured unit, including `-fpic`, `-fno-strict-aliasing` and `-fstack-protector`, with GCC 4.4.0. The reproducing flag set is known. The retail compiler command is unknown. The original 1,256-byte object has SHA-256 `6a0d16c924cd6b90ddb9add5c95e401606c1618ff8942ab195693f75a2bb9546`. Its selected span has SHA-256 `14782be9ab1da8627f5c711e93fc8ebde7567366e40da995b7cad8816d9bf4b3`. All 148 non-relocated bytes match, with the original REL fields at +134 for `R_ARM_THM_CALL` and addend −4, +140 for `R_ARM_BASE_PREL` and addend +116, and +144 for `R_ARM_GOT_BREL` and addend zero.

The ordinary shared link resolves the failure BLX to `__stack_chk_fail` at ARM PLT `0x27e850` with a real `R_ARM_JUMP_SLOT` at `0x673d10`. The PC-relative literal establishes GOT origin `0x673b88`. The guard index `0x2ec8` resolves to the zero-initialized slot at `0x676a50`. It carries a unique `R_ARM_GLOB_DAT` naming the undefined runtime Object `__stack_chk_guard`. The link reproduces the entire selected function and the pinned GOT/PLT context. The full private linked ELF has SHA-256 `21f4ac6386723043a7860dae442897d4bb451943ce3261630413c46ba9289838`. Seed objects, runtime imports and in-function literals receive zero separate credit.

The first-object driver returned zero with its Windows Job empty after two Cygwin child-fork failures reporting heap error 487. Its `STOPPED` receipt, empty stdout and stackdump, and six lines of stderr were retained. Separate pure and independent audits accepted the unchanged object. The raw Objdiff command rejected the original object with the sole cause `Unsupported ARM implicit relocation 25`. No raw report was emitted, so both raw scores are null. Both linked sides scored 100% across the complete function, including all five literal words.

| Private evidence | SHA-256 |
| --- | --- |
| Fresh 258-response Ghidra capture | `3ec302b72bf7a3b8aec973a18572049a6ae4a62e160f1ab39f9540d09e53f822` |
| Original stopped compile terminal | `8c2fd9ac25beae4f5cf22f6b49fccec45372a9d135ee307bd3c15b069d67c18c` |
| Retained original compiler stderr | `eb721d61989b595b7768995928680b100c428a017c54942cf96b819cf6d61e13` |
| Original object continuation comparison | `924bb22109df1e6a032ca7dcc17d71dfd3b3d212a1f34334ccd07728bda8fefc` |
| Independent normal link proof | `b8f94c74b0ce52e1ba3ae903e03cb812b1a7d86e943761906dfdbd3e78d42916` |
| Independent paired Objdiff proof | `4d229112d1517c93e48c89a59554b346ef12ba0a6d6a4575c2f413fa59cb6bce` |

## Production verification

The 157-unit retail record and rebuild passed with identical report SHA-256 `d3001983bc10a1855eb114f06c771cc4a0ca248f471e437c802789d566d7457d`. The full original object and normal ELF remain byte-identical to the private artifacts above. The installed source preserves the private basename; its flags explicitly retain the original C++ language selection.

A fresh installed replay forbade retail-file access and verified both this loop and the metatype factory in 19 successful captured tool calls without an external retry. All four original and linked replay artifacts equal the record and rebuild artifacts. This loop contributes 160 verified game-code bytes, with no additional data, dependency or complete-unit credit. Clean-clone and exact-commit CI checks remain required publication gates.

