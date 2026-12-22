# SoundManager::init (0x36f818, 288 B)

Symbol: `_ZN12SoundManager4initEv`. Status: blocked (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags). The code bytes match, but full verification is blocked by the switch's jump table.

Semantics are verified from retail:
- Set the initialised flag (+560 bit 2).
- Configure vox: `Set3DGeneralParameteri(2, 4)`, `Set3DGeneralParameterf(0, 1.1f)`, `SetPriorityBank(1, -1000, 10, 2)`.
- For each sound whose DVD name contains `sfx_` or `vfx_`: open a data handle. Sounds 207, 208, 242–245, 258 and 259 go to priority bank 1 (a jump table over 207..259).
- Clear the four channel slots of every sound.

Results (3 attempts):
- `tryunit --measure`: 288/288 B, 0 non-relocation differences (64 relocation fields).
- Full tryunit: `MISMATCH (ValueError): generic GOT: relocation outside selected code or not canonical REL`. The cause is the `.L7` GOTOFF32 jump-table reference; the generic GOT mode does not support jump tables yet. The jump table's contents in .rodata have not been compared.

Key finding: `_getResId(i)` must be its own statement (`int resId = _getResId(i);`) before `FileManager::s_mgr->_GetDvdName(resId)`. Called inline, GCC loads `s_mgr` before the call. That hoists the GOT load out of the loop and gives a 60-byte frame (280 B, 141 differences). With the separate statement the GOT load stays in the loop and retail's 68-byte frame and spills come out.

No effect: writing each case with its own `SetPriorityBankId` call (they merge back into one block).

Next step: run the full tryunit again once the GOT mode supports jump tables (infra-got's jump-table queue).
