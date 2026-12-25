# DataReloaderManager::checkFiles

## Update 2026-12-25: matched (r29-w3)

360/360 bytes, EXACT in `tu-data-reloader-manager`. Attempt 7 (first of the return visit).

The body of the saved form was right. Only the place of the destructor in the file was
wrong. The two swapped moves (`mov sl, r8`, `adds r7, r6, #0`) are copies that IRA puts on
the edge into the second loop in ascending pseudo number, so retail's GOT base has a lower
number than `this`. GCC creates the GOT pseudo that early when ivopts prices a symbol
address, and it does so only once per compilation: `force_expr_to_var_cost` fills static
cost tables in the first function that needs them. In retail that function is checkFiles,
in our unit it was the destructor.

The compile order follows the call graph. Undefined callees get their nodes in the order
in which GCC analyses the callers, last definition first, and the callers of the newest
node are compiled last. With the destructor defined before checkFiles (as in West Coast
Hustle's source) checkFiles is compiled before D1/D0/D2, which is also retail's address
order.

- Symbol: `_ZNK19DataReloaderManager10checkFilesEv`, retail 0x366aac,
  360 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN14FileSystemBase16s_fileSystemBaseE`.
  - Read-only strings: the sconsmakedata command, "Can't open file for
    reloading the data:" and "File reloaded:".
- Best result: size 360/360, non_reloc_diff=223 (attempt 1; this file).
- Control flow and calls match. The difference is scheduling and registers:
  retail loads the `hasChanged` virtual (FileSystemBase slot 9, +36) before
  computing the two inline STLport `c_str()` arguments, and spills it to
  sp+12.
- Also tried, all equal or worse (356 bytes):
  - swapped loop compares;
  - an if-form `c_str()`;
  - explicit locals for the file system and the directory.
- Layout:
  - entry: +0 reloader (slot 2 reload(stream, path)), +4 directory
    string, +28 path string, +52 changed flag.
  - STLport short string: `c_str` is buffer if `[+20] == &[+16]`, else
    `[+0]`.

## Inside the TU source (r4-misc)

The source file now holds the whole TU with STLport's real string accessors
(`_M_using_static_buf`, `_M_Start`, `c_str`, each inline and const) and a const
`isFileNewerThan`. Compiled in `tu-data-reloader-manager` it is 360/360 B and
all branches agree. One difference is left: before the second loop retail has
`mov sl, r8` (the GOT base) at +0xaa and `adds r7, r6, #0` (`this`) at +0xac,
ours has them the other way round.

Wrapping the rebuild in `if (anyChanged) { ... if (entry->changed) { ... } }`
gives the same bytes. Six attempts in all, limit reached.

## Round 21 (worker r21-d11)

No proposal. The two moves are register copies that the allocator puts on the edge into the second loop, in ascending order of
the pseudo registers: `this` is 153 and the GOT base 155. Retail has them reversed, so the value copied to r7 has the
higher number there. A parameter always gets its number before the GOT base, and a source-level copy of `this` gets a
lower one still. No source form was found. Attempts so far: 6.

Free recheck 2026-12-25 (not counted): DataReloaderManagerCheckFiles.cpp in today's tu-data-reloader-manager: 360/360, 4 differing bytes.
