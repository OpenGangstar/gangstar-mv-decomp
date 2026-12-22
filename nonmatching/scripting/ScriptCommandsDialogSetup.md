# ScriptCommands::Dialog::setup (0x2fcbb0, 388 B): near match

Source: `ScriptCommandsDialogSetup.cpp` (unit `script-commands-dialog-setup`,
GOT generic, removed from config).

obj_size 388 = retail, non_reloc_diff 8. Every block and register
matches. The only difference is argument-setup order in the two
`MenuManager::setText` calls on the cached `menu` pointer (r7). Retail
emits `movs r1,#2; add r3,sp,#28; adds r0,r7` and
`mov r2,sl; movs r3,#0; adds r0,r7`, setting `this` last. GCC emits
`adds r0,r7` first. Tried: a reference instead of a pointer for `menu`,
and declaring `lines` at the top of the function. Neither changed it.
