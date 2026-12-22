# ScriptCommands::VarSet::setup (0x2f4860, 104 B): blocked by a tool problem

Source: `VarSetSetup.cpp`. It is the combined file from which
script-commands-combat-a was split; VarSet::setup and IntVector are the
parts that matter here.

The code is byte-identical: measure reports non_reloc_diff 0. The
function also loads SaveGame::s_missionInterLockID and
s_missionInterLockValue through the GOT, so it needs
`miami_got_generic_v1`. That mode's inline-asm check rejects the
asm-label declaration for the GCC clone
`_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.0`
("inline assembly is not allowed"). Clone labels currently work only in
the default (non-GOT) mode. Recheck once GOT mode accepts clone labels.
