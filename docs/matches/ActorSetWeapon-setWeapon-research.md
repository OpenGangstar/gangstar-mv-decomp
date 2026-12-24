# ActorSetWeapon::setWeapon (0x2f4164, 324 bytes)

## Update 2026-12-25: matched

`ActorSetWeapon::setWeapon` (0x2f4164, 324 bytes) is exact in `tu-script-commands`, together with every other selected
function of the unit. This visit used four forms, on top of at least five earlier ones (the exact number is not established).

The open difference was the order of the last two blocks. The `getPreviousWeapon() == -1` block had a frequency of 1,371
and the ammunition block 2,249, because GCC predicts a branch as unlikely when the first block of its target makes a call.

Forms of this visit, all 324 bytes:

1. A null-check helper on the character in the previous-weapon block. The block order is right, but a global pointer is
   loaded after the multiplication.
2. As 1, with the ammunition type and `Player::s_player` named before the product. The load order is right, one constant
   uses r3 where retail has r1.
3. As 2, with the two arms of the clip test swapped. The register is right, the block order is the reverse.
4. As 2, with the helper on the player in the `else` arm and none in the previous-weapon block: exact.

What the match shows:

- A helper of the form `if (!p) return 0; return p;` leaves no instruction (phiopt removes it). At the time the branches are
  predicted it still ends the first block of the arm, so the call behind it no longer counts against the branch. The
  other arm then gets the low probability and moves out of line. Whether retail had such a helper is not known.
- Naming the callee's result and copying the global pointer to a local before the product puts the load of the global in
  front of the multiplication.

## History before the match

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
