# Script::findObject (0x2e7e78, 508 B) - code matches, unit blocked

Source: `ScriptFindObject.cpp`, the whole of `src/game/scripting/Script.cpp`
plus this function. Compiled in `tu-script`, every instruction, branch and
literal agrees with retail (508/508 B).

It is not in the unit because of one string. The retail linker stored
"Vehicle" (0x5bc61c) as the tail of this file's own "FollowTargetVehicle"
(0x5bc610). The object holds the two strings separately, so its
`.rodata.str1.4` (168 B) has no single retail span, and `merged_foreign` with
`suffix` is refused for a string inside the unit's own TU. Error:
`generic GOT: .rodata.str1.4: retail span overlaps a named symbol`.

Writing "Vehicle" as `"FollowTargetVehicle" + 12` is no way round: GCC then
shares the address in a register and the code differs.

"Player", "Cover" and "Target" are owned by other files' pools, the last two as
suffixes ("debugNPCCover", "MRTColorTarget"). They verify as named arrays with
`merged_foreign` and `suffix`.

Next step: a tool rule for a string merged into the tail of another string of
the same TU.
