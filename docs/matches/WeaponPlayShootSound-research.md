# Weapon::playShootSound (0x2c6084, 664 B)

## Update 2026-12-25: matched (r29-w5, attempts 7 to 9)

`Weapon::playShootSound` is in `src/game/combat/Weapon.cpp`, unit `tu-weapon`. The whole unit is EXACT, 57 functions.

- Attempt 7: `Player::s_player == character` instead of `character == Player::s_player`, with the upcast in an inline helper. Same bytes as before.
- Attempt 8: case 10 first in the switch, as in `playReloadSound`. 664 bytes, 10 different: only the operand order of the five comparisons with the player.
- Attempt 9: the plain `character == Player::s_player`, with the upcast in the expression itself and without the helper. Equal.

The cause of the reload difference: reload hands out its scratch registers in rotation, over all blocks in source order. Only cases 7 and 8, case 9, case 10 and the
position copies take part. From the registers in retail (r2 for `shootSoundHandle == -2`, then r3 and r1 in the `GetPosition()` branch) it follows that case 10
comes before cases 7 to 9 in the source. The block order in the object code does not show this.

The cause of the operand order: when the front end sees the comparison of a parameter with a conditional expression (the upcast tests for null), it puts the parameter
last. With an inline helper the comparison is folded later, on SSA names, and the older name, the parameter, comes first.

Consequences in the unit: `Player` is now a class with its real bases in place of the hand-written dispatch table, and `value6c` is unsigned. The bytes of the other
functions stay the same. The function stands after `playReloadSound` in the file, because GCC compiles the later of the two first and retail has its jump
table (0x5ba440) in front of the other one (0x5ba474). Moving it changed no code and is not counted as an attempt.

The source of the earlier form is removed. Everything below is history.


| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN6Weapon14playShootSoundEP9Character` | 0x2c6084 | 664 | removed |

Compiled inside `src/game/combat/Weapon.cpp` with the flags of unit `tu-weapon`. Best: 672 of 664
bytes. Zero match credit. The jump table, every case and its block order agree. What differs:

- the reload registers of the position temporary (kept in r8): retail reloads it through r3 and r1
  in the `GetPosition()` branch, GCC here through r1 and r2. Retail's two copies then end in the same
  three instructions and are merged (`b +0x3c`); here they differ in one register and are not (+8 bytes);
- the scratch register of `shootSoundHandle == -2` (r2 in retail, r1 here), from the same rotation.

Forms tried (6): case 15 last, first, and before case 13 (this order gives retail's layout); the loop
handle in a local (fixes the store order); the loop start as an inline SoundManager helper (same
bytes); the inverted position test (688 bytes).

## Round 21 (r21-d20)

Read only; nothing was compiled. The cause is the order in which reload hands out its scratch registers. That order depends on every earlier
reload in the function, so the difference must come from a statement before the first position copy. No form was found. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted), `Weapon::playShootSound` (0x2c6084): `WeaponPlayShootSound.cpp` in today's `tu-weapon`: 672/664, 415 differing bytes.
