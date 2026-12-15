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

Sibling _Debug_GetLoadedRessources(int*) is EXACT with -fno-ivopts (unit
file-manager-loaded-count). Next hypothesis: unsigned/!= loop condition
(`i != index->count`) with -fno-ivopts, or loop counter compared against a cached
local count.
