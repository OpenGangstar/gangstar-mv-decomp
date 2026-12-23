# ActorSetWeapon::setWeapon (0x2f4164, 324 B): near match

Source: `ScriptCommandsCombatL.cpp` (unit `script-commands-combat-l`, GOT
generic, removed from config).

The source also holds an earlier draft of StoryWaitPhoto::update, which has since been matched in
`src/game/scripting/ScriptCommands.cpp`.

ActorSetWeapon::setWeapon: obj 328 B, retail 324 B. Retail places the
`getPreviousWeapon() == -1` block before the `clips * clipSize`
setAmmo block at the end, so a short `beq` reaches it. GCC places it
last, so it needs `bne` + `b` (+4 B). Keeping `int spareClips = ammo /
clipSize - 2; if (spareClips < clips)` gives the retail `subs #2; blt`
form (a direct expression folds to `subs #1; ble`). Tried: early return
versus if/else for isPlayer, and inline helpers for both blocks. None
changed the block order.
