# MenuManager::setup (0x356dd0, 2920 B): draft

Status: a draft that has never been compiled. 0 of 6 attempts used when it was written.
No match is claimed. `MenuManagerSetupDraft.cpp` is a fragment for the translation unit in
`MenuManagerBssBlock.cpp`, because setup uses that file's anchored `.bss` block.

From the retail listing: every call and its order, the allocation sizes, the source line
numbers and allocation categories passed to `CustomAlloc`, the widget slots, the strings,
the offsets and the constants.

From the retail symbol table: all function, class and static names.

From Ghidra (read only, as a guide): the grouping of the long middle part into statements.

From the WCH source: the statement shapes (cursor loop, parameter block, `RegisterState`
calls). Miami adds the rental count, the chapter textures and the text flush callbacks.

Names of locals and of the hud field `unknown44` are provisional.

## Listing facts to keep

- The frame is 0x89c bytes. Rental file stream at sp+0x474, its data stream at sp+0x44;
  texture file stream at sp+0x54, its data stream at sp+0x34; parameters at sp+0x10.
- A rental count of zero or less skips the table (out-of-line block at 0x3578d6).
- `widgets.resize(35)` calls `reserve(52)` out of line at 0x3578de.
- The menu object is 0x124 bytes. It is cleared, then built by `MenuFX`'s constructor; its
  second vtable pointer is at +0x100.
- The widget slots are not filled in order: 32 follows 19, and 26, 27, 25, 31 follow 24.
- There is no line 0x1f4; `DemoBuy` is on line 0x1f5.
