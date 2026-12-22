# CCustomFileSystem::createAndOpenFile (0x2d66b8, 224 B), nonmatching

Source: `CustomFileSystemCreateAndOpenFile.cpp`, intended as a generic GOT
unit with `-fstack-protector` added. The function has a 256-byte stack
buffer and calls `__stack_chk_fail`.
- Globals: `__stack_chk_guard` and `gPhonePerf` (flag at +41).
- Strings: `.rodata.str` "_lo", "_hi" and the CCustomFileSystem.cpp
  source path at 0x5bb054.

Best result (local opcode diff with `-fstack-protector`; the harness was
not run): same length (90 instructions) and a 24-line diff in two places.
1. Retail sets up the allocation arguments `movs r2, #101` before
   `movs r3, #1`; we emit the reverse.
2. Retail keeps the function result in r0 across the stack-canary check
   from all three paths: the base `CGlfFileSystem::createAndOpenFile`
   result, the opened file, and 0 after `drop()`. We keep it in r6 and
   move it to r0 late, which shifts the epilogue and the out-of-line
   blocks.

Tried, without effect:
- an inline `operator new(size, file, line, category)` calling
  `CustomAlloc`; this gives the retail size 44 with no null check;
- a placement new on `CustomAlloc`, which adds a null check and is worse;
- a single result variable, early-return forms, a ternary and a bool
  local for `isOpen()`.

`if (!file->isOpen()) { file->drop(); file = 0; } return file;` is the
closest form and is the one in the source.
