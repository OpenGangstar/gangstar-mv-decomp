# FileManager::_Debug_GetLoadedRessourcesCount() — 0x28199d, 38 bytes — nonmatching

Source: FileManagerLoadedCount.cpp (WCH FileManager.cpp:50 body; Miami ResourceState
is 16 bytes with `loaded` at +12).

Base flags: -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing -fsigned-char.

Attempts:
1. Base flags, `if (loaded) ++count` -> 36 bytes; ivopts strength-reduces the
   record pointer (`adds r2,#16`) where retail re-indexes `lsls r1,r3,#4` each pass.
2. + -fno-ivopts -> 38 bytes, single byte diff at +0x20: retail loop exit `bne`
   (d1f6), ours `blt` (dbf6). Everything else identical.
3. Base flags, `count += resources[i].loaded` -> 32 bytes, worse.

4. In `tu-file-manager` (which has -fno-ivopts): guard `count > 0` and a do/while loop ending in
   `++i != total` with a local `total` -> 38 bytes, `bne` as in retail, one byte left: retail
   compares `cmp r3, r4` (index, count), ours `cmp r4, r3`.
5. As 4 with `index->count` read again in the loop condition (the saved source) -> the same bytes.

Five of six attempts are used. GCC orders the operands of an equality comparison by SSA version,
and the count is loaded before the index exists. `bne` with the index on the left is what ivopts
writes, so retail was probably built with ivopts and kept the indexed access for another reason.
_Debug_GetLoadedRessources(int*) and the name scans need -fno-ivopts in our source, while
StringToBaseName and _Debug_ClearLoadedRessources match only without it, which points the same way.
Next hypothesis: with ivopts enabled, a form of `resources[i].loaded` that ivopts does not turn into
a pointer increment.
