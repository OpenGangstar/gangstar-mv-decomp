# Player::Respawn() (0x329aa8, 728 B) - nonmatching (loop rotation and block placement)

miami_got_generic_v1 candidate. The size matches (728 B). There are 175 non-relocation byte
differences, from two causes:

- **Spawn-point search loop.** Retail tests `object->active` at the loop top and `object` in the
  latch. Our `for (...; object && object->active; ...)` puts both tests in the latch. Register use
  then differs inside the loop: retail keeps `best` in r9 and the two GetPosition temporaries in
  r8/sl; we use r8 and fp/r9.
- **Placement of the cold `unknown749` store.** Retail emits it after the loop body. We emit it
  before.

Things the form gets right:
- the call sequence and virtual slots: Character +92/+128/+364/+392 and Player primary
  +36/+72/+80;
- the odd store `unknown750 = unknown749 ? 0 : unknown749`, written with an inverted `if`;
- the vehicle branch with the EnvZoneMgr ambient sound;
- the nearest metatype-183 spawn point, tracked by distance squared with an fcmpgt compare;
- the HUD-mode exits.

Forms tried:
1. The first form.
2. Inverted `unknown749` condition plus `for (; object; ) { if (!object->active) break; }`.
   The loop shape is closer, but the frame grew by 4.
3. Inverted condition with the original loop. This form, kept here, has 175 differences.
4. `continue` on the metatype test. Same bytes as form 3.
5. `while (object) { if (!object->active) break; ... }`. Same result as form 2.
6. In the merged unit (`PlayerRespawnMerged.patch`, applies to `Player.cpp` with its declarations): an inline
   setter with an early return for `unknown750`, and a `for` loop on `object` with
   `if (!object->active) break;`. 720 / 728 bytes.

The attempt limit (6) is used up. Findings of form 6, not compiled further:
- The store after the `unknown749` test now sits after the loop, as in retail, but the two arms are
  exchanged: retail falls through to the case `unknown749 == 0`.
- With the direct exits from the loop, the `active` test moves out of the latch position, but the block for
  metatype 183 becomes part of the main path. Retail keeps it out of line, at the end of the search. In
  form 3 the block was out of line, because the test of both conditions made the loop body less frequent.
