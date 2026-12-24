# Player::canDetect (`_ZN6Player9canDetectEP9Character`, 0x327bd4, 560 B)

Status: nonmatching after 6 attempts (round 8, worker audio). GOT generic mode (got-tools-v2).
Census kinds: PLT and RELATIVE-named (`CHudManager::s_hudManager`).

The semantics are fully decoded. The kept source is attempt 5: 552/560 B, **61 non-reloc diffs**.

Fields and slots:

| Item | Meaning |
|---|---|
| Character 0x4f0 | `aiTarget` (LevelObject*) |
| Character 0x64c | `meleePartner` (Character*) |
| Character 0x688 | `meleeState` (nonzero int) |
| Player interface slot 18 (+72) | active weapon |
| Character slot 67 (+268) | getVehicle |
| Character slot 79 (+316) | getCurrentWeapon |
| CHudManager +144 | HudScreen* |

Remaining differences in attempt 5:
1. **First compare** (`aiPartner == target`): retail has `cmp r6, r1`, ours has `cmp r1, r6`. Both source orders gave the same output.
2. **Vehicle visibility return:** retail duplicates a `movs r0, #0` return block inline after `!vehicle->isVisibleOnScreen()`; ours branches to the shared return-false block.
3. **HUD manager load:** retail loads `s_hudManager` after the `target == meleePartner` compare on each path, with the outer-zone path falling into the inner-zone call that reuses r5. Our hoisted local `hud` loads it before the compare. Without the local, the layout is worse (165 diffs).
4. **Final compare:** `target->meleePartner == self` gives `subs r0, r7, r0`; retail has `subs r0, r0, r7`. Not resolved with locals either.
5. Size is 8 B short: the duplicated return block and the HUD load placement.

## Diagnosis r21-d22 (saved form recompiled unchanged; still 6 attempts)

552 of 560 bytes. The four differences are the load of the HUD manager in both arms, one return block, and two compares. The proposal
for 0x327bd4 (confidence medium) covers all of them: a local copy of `this`, one combined visibility condition, the HUD manager read
in both arms, and a getter for the melee partner. The block reordering simulator gives retail's order for it. It has not been compiled.

## Round 22: approved form compiled in the unit (one compile that the user approved)

Attempts so far: 7. No attempt is left.

`PlayerCanDetectMerged.patch` (against `src/game/characters/Player.cpp`) holds the compiled form: the approved body
word for word, with the declarations it needs. `PlayerCanDetect.cpp` is still the older attempt 5.

- 560/560 bytes, and one byte differs outside relocations, at +0x1a2: retail has `cmp r6, r3` (429e), ours has
  `cmp r3, r6` (42b3). It is the comparison in `if (target == meleePartner)` before the HUD zone tests.
- The other differences of attempt 5 are gone: the `return false` block, the HUD manager load in both arms, the
  first comparison and the last one.
- The thunk `_ZThn4_N6Player9canDetectEP9Character` equals retail.
- With the patch, every other selected function of the unit has retail's bytes at object level. The declarations
  alone, without the function, passed `tryunit` for the whole unit.
- Config for a later match: `__aeabi_fcmplt` leaves the `open_extras` list of `Player::Update`, and
  `external_functions` gets LevelObject::isVisibleOnScreen, Weapon::getRangeSQ, Weapon::isMelee, both HudScreen zone tests
  and Character::canDetect.

The patch adds two small inline forwarders, `getActiveWeapon` and `getCurrentWeapon`, because the unit names both
virtuals `getWeapon` and the approved body had to stay as it was. It also moves the fields from +0x650 to +0x68b
from Player to Character, because the body reads `target->meleeState`.

Next idea, not compiled, needs the user's permission: read the partner in that one test through the getter,
`if (target == getMeleePartner())`. The getter gave retail's operand order in the first comparison.
