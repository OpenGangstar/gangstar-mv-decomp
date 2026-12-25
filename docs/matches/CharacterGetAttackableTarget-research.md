# Character::getAttackableTarget

Update 2026-12-25: matched in `tu-character`, 804 bytes, round 29, 3 attempts in that visit (9 in total). The source has no branch hints.

What made it match:

- The candidate filter is `if (object != this && isCharacter(object)) { ... }`. With `continue` the jump threading put the block with
  `isTargetable()` at the end of the insn chain. Reload hands out r0, r2 and r3 in turn along that chain, so the slot offsets got other registers.
- `int i` is declared before `bestScore` and `best`. The order of the declarations sets the order of the loop PHIs and with it the order of the
  zero assignments before the loop (index copy, best, score, index). Reload takes the zero for `best` from the register set last before it.
- `_M_insert_overflow` of the `Character*` vector is a local clone in retail (0x313c20, 86 bytes, three constant arguments).
  `insertCharacterOverflow` is a stand-in with `noinline`, listed as a local extra. Its bytes are verified, but it gets no credit.

| Attempt | Size | Differing |
| --- | ---: | ---: |
| `_M_insert_overflow` not declared `inline` (still inlined, breaks `AllInOneInfo::Construct`) | 888 | 597 |
| saved form with the stand-in on today's vector class (rebuild, not counted) | 804 | 525 |
| nested filter conditions | 804 | 5 |
| index declared first | 804 | 0 |

## Earlier notes (from the near-miss README)

| `getAttackableTarget()` | 0x313c78 | 804 / 804 | see below | 6 |
- `getAttackableTarget`: register choice only. Retail sets r0 to the candidate before it loads the
  `isTargetable` slot, so the slot offsets are reloaded through r2 and r3 where ours uses r0, r2 and
  r3; and the zeroed loop index and best pointer have r6 and r7 exchanged. Dividing in a separate
  statement (`proximity /= ...`) is needed to convert the weapon range before the first call. The
  vector overflow helper stands in for the retail local clone at 0x313c20 and has its size (86).
- Free recheck 2026-12-25 (not counted): `getAttackableTarget`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 888/804, 597 differing bytes. The saved `insertCharacterOverflow` was replaced by the unit's own vector helper, so this size cannot be compared with the 804 bytes recorded above.
