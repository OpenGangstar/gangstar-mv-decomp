# StoryWaitPhoto::update (0x2f2530, 312 B) and ActorSetWeapon::setWeapon (0x2f4164, 324 B): near matches

Source: `ScriptCommandsCombatL.cpp` (unit `script-commands-combat-l`, GOT
generic, removed from config).

StoryWaitPhoto::update: obj_size 312 = retail, non_reloc_diff 6. The only
difference is the order of the four out-of-line setText blocks. Retail
puts the 0x3064 block (bit 0x100000) first, then 0x3062, 0x3065, 0x3063.
GCC emits them in test order. Tried: a plain else-if chain, a negated
last test, fully nested inverse ifs (same result), and a `text` variable
(merges the calls, 268 B).

ActorSetWeapon::setWeapon: obj 328 B, retail 324 B. Retail places the
`getPreviousWeapon() == -1` block before the `clips * clipSize`
setAmmo block at the end, so a short `beq` reaches it. GCC places it
last, so it needs `bne` + `b` (+4 B). Keeping `int spareClips = ammo /
clipSize - 2; if (spareClips < clips)` gives the retail `subs #2; blt`
form (a direct expression folds to `subs #1; ble`). Tried: early return
versus if/else for isPlayer, and inline helpers for both blocks. None
changed the block order.
