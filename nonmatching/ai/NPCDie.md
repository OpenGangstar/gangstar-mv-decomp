# NPC::die (0x3260a0, 252 B): nonmatching

Source: [NPCDie.cpp](NPCDie.cpp), the best form at 23 diff lines, 106 vs
109 instructions. Use the base GOT flags.

Behaviour, verified from retail:
1. Call `Character::die`.
2. If bit 21 of +0x6fc is set, clear the kill tag and call
   `ScriptManager::taggedKilled()`.
3. If the NPC is not a critter, call `equipWeapon()`.
4. Stop here unless drops are allowed and the NPC is not protected.
5. If weapon (+0x6b0) flag 8 is set: `Item::drop(metatype, position, 0, true)`,
   then RemoveAndDestroy the weapon and clear it.
6. If cash (+0x700) > 0: `Item::drop(32, ...)`, or `Item::drop(33, ...)`
   when the body is under a vehicle.

`__builtin_expect(weapon->flags & 8, 1)` together with the
`isUnderVehicle()`-first branch fixes the drop chain.

Remaining difference: retail places the kill-tag block, followed by a tail
copy of the isCritter test and the equipWeapon call, directly after the
epilogue (bb-reorder duplication: 3 extra instructions). GCC 4.4 here puts
them after the drop chain.

Tried, with no improvement: `__builtin_expect` on the critter test, on the
tag bit, and on `!drop`.

## Attempt count: 6 (limit 6)

The plain form, the hint on the weapon flag, the isUnderVehicle-first branch and the three hints
listed last.
