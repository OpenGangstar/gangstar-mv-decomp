# CCustomFileSystem::createAndOpenFile (0x2d66b8, 224 B)

## Update 2026-12-25: matched (r29-w5, attempts 10 and 11)

`CCustomFileSystem::createAndOpenFile` (0x2d66b8, 224 bytes) is in `src/game/rendering/CCustomFileSystem.cpp`, unit `tu-custom-file-system`. The whole unit is EXACT.
It now has `-fstack-protector`, because retail reads `__stack_chk_guard` here. The other functions of the unit keep their bytes.

- Attempt 10: the function in its real unit, with `CGlfReadFile` derived from `IReadFile`, a result of type `IReadFile*`, and early returns. Same 45 bytes
  different: file and result still share r6.
- Attempt 11: two variables of the program, `IReadFile* result` and `IReadFile* file`. Equal, including the order of the 101 and the 1 in the allocation.

The cause: the copyrename pass joins the names of two values that are copied into each other, unless both belong to a named variable of the source. A returned
expression has only a compiler temporary, so it is joined with `file`, and leaving SSA form then gives both one register. It lives across `isOpen()` and so it cannot
be r0. With two named variables the result has a register of its own, r0, on all three paths. If-conversion then moves the copy `result = file` above the test, as in retail.

This function is the class's key function, so the unit now also emits the vtable `_ZTV17CCustomFileSystem` (0x644fe0, 116 bytes). It is declared as an extra
definition and gets no credit. The names and the order of the `CGlfFileSystem` members come from retail's vtable; their return types are assumptions where unused.

The source of the earlier form is removed. Everything below is history.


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

## Round 21 (r21-d9), no proposal

The kept form was recompiled unchanged with `tu-custom-file-system`'s flags and `-fstack-protector` (224 bytes, 45 differ).
Three test snippets (`hoist.cpp`, `hoist2.cpp`, `hoist3.cpp`) repeated the end of this function with other names, which is not allowed. Each counts
as an attempt: attempts so far 9 (before round 21: 6). None gave retail's code. When the local had the derived class, the function returned the base class and
the local was set to 0 before the return, the base call's result stayed in r0, as in retail. Zero and the opened file still went through r6.
Retail copies the file to r0 before it tests `isOpen()`. That fits a copy block with one predecessor that if-conversion moves above
the branch (inferred, not shown).

Free recheck 2026-12-25 (not counted): `CustomFileSystemCreateAndOpenFile.cpp` in today's `CCustomFileSystem.cpp`: 192/224, 125 differing bytes. The unit has no `-fstack-protector`, and its flags were not changed.
