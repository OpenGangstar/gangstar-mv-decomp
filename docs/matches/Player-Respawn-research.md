# Player::Respawn research

## Update 2026-12-25: matched (r30-w7, attempts 10 to 12)

`src/game/characters/Player.cpp`, unit `tu-player`: `_ZN6Player7RespawnEv` 0x329aa8 (728 bytes), linked and exact.

| Attempt | Form | Size | Differing lines |
|---|---|---:|---|
| 10 | form 8 with the member at +0x1c as a pointer (`attachedBody`), still in a helper that returns the joined value | 720 | the first loop test is not copied before the loop |
| 11 | plain `object && object->attachedBody` with the pointer member | 728 | 8, order of two statement pairs |
| 12 | `nearestDistance` declared before `nearest`, and `nearest` assigned first in the loop | 728 | exact |

Cause: the member at +0x1c is a pointer, not an integer. Both parts of the loop condition then get the pointer heuristic (85% each), the body
is less frequent than with one joined test, and block order and allocation are retail's. No helper is needed.

`Player::Update` is an open extra of the unit. `CameraManager::updateUpVector` and `WantedLevelManager::forceWantedLevel` are no longer on
its list, because Respawn uses them too.

The patch and the source file that the older notes name were removed after the match.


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

## Diagnosis r21-d22 (form 3 recompiled unchanged; still 6 attempts)

Both differences come from one probability. `object && object->active` tests `active` with a branch of its own at 50 percent. Retail's
block order needs 85 percent for `object` and at least 95 for `active`. The two separate exits of forms 2, 5 and 6 give 91 for both.
The condition `object ? object->active : 0` should give 85 and about 100, because the loop exit rule then applies to the joined value and
jump threading takes the null case out of it. The block reordering simulator gives the complete retail order for these values,
including the cold `unknown750` store. The proposal is for 0x329aa8 (confidence medium: the loop registers were not calculated).

## Round 22: approved form compiled (one compile that the user approved)

Attempts so far: 7. No attempt is left.

`PlayerRespawn.cpp` now holds the approved form: form 3 with `object ? object->active : 0` as the loop condition,
compiled as this standalone file with the flags of unit `tu-player`. It was not put into `Player.cpp`, because the
approved text is a change to this file and its body does not fit the names of the unit.

Result: 728/728 bytes with 175 differing bytes outside relocations, the first at +0x92. That is the count recorded
for form 3, so the conditional expression most likely had no effect. The predicted block order did not appear.
The two objects were not compared with each other.

Free recheck 2026-12-25 (not counted): PlayerRespawn.cpp in today's tu-player: 728/728, 175 differing bytes.

## Round 29 (2026-12-25): two forms, 9 attempts in total, parked

`PlayerRespawnMerged.patch` now holds form 8 and applies to today's `Player.cpp`; the standalone file is removed.

8. Form 3 in the unit, with the manager pointers declared const and the loop condition as an inlined helper that returns a value:
   `static inline int isListed(const LevelObject* object) { return object ? object->mayhemDisabled : 0; }`.
   724/728 bytes. **The block order is now retail's everywhere**, including the cold `unknown750` store and the metatype block.
   (The conditional expression written in place, form 7, is folded to `&&` by the front end, so it had no effect.)
9. Form 8 with `object && object->GetMetatype() == 183` as an inlined helper. The metatype block moves into the main path. Worse.

What is left in form 8 is the allocation inside the loop (IRA dump 178r, region 1):

| Value | Retail | Form 8 |
| --- | --- | --- |
| `nearest` | r6 in the loop, r9 outside | r9 in both |
| Character `this` | r6 outside, stack in the loop | r6 outside, sl in the loop |
| address of the second position | sl | r6 |
| x and y difference | r9, fp | fp, stack |

Cause: the frequency of the edges into and out of the loop is too high in relation to the loop body. `nearest` stays in the outer
register r9 because the move cost, 4 * (entry 76 + exit 136) = 848, is above the gain of a low register, 780. With an exit frequency
below about 118 `nearest` goes to r6. The Character pointer has priority 288 (cost 992 in the loop plus 2464 for the edges) and must
fall below the y difference (212), which also needs fewer edge executions. Our probabilities are 85 percent for `object` and 100 for
`mayhemDisabled`. Next: a loop form that keeps the test of `mayhemDisabled` near 100 and gives `object` about 93 to 95 percent.

Lead from GS3DStuff::forceDespawn(int), matched the same day: the member at +0x1c (`mayhemDisabled` here, the second loop condition) is a
pointer, not an integer. That changes its branch probability from 50 to 85 percent. No form with a pointer was compiled here.
