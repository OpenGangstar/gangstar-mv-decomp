# Character::init() (0x3102e8, 760 B) - nonmatching (instruction scheduling)

miami_got_generic_v1 candidate. The size matches (760 B). There are 10 non-relocation byte
differences, all from three pairs of independent instructions scheduled in swapped order:

- First `EventManager::attach(22, receiver)` call: retail sets `r2 = receiver` before
  `r0 = s_eventManager`. We set them the other way round.
- `removeMainAnimation(0)`: retail emits `movs r1, #0` before `r0 = this`. We do the reverse.
- In the AnimationSlot reset of `slots[0]`: retail emits `lsls r2` (for offset 804) before
  `str r1, [r4, #812]`. We do the reverse.

Everything else matches, including the Miami-only behaviour, which has no WCH counterpart (the WCH
init is three stores):
- about 100 field resets and their store order;
- the `p_fire_00.bdae` fire objects;
- the AI behaviour reset;
- the burn-effect disable;
- the 39-entry -1 fill;
- two 32-byte AnimationSlot resets;
- the critter check;
- two `setAnimation2(83 or 91, 1.0f, false, 6, 125, 0)` calls.

The fields at +996 and +1160 are floats, which is why their zeros are materialized separately.
EventManager::s_eventManager is cached in a local; retail loads it once.

Forms tried:
1. Field order taken from the retail store order.
2. Slot-reset order fixed; `s_eventManager` cached.
3. +996 as a float. This form, kept here, has 10 differences.
4. A `receiver` local declared before `events`. Worse.
5. `events` as a reference.
6. A `receiver` local declared after `events`.

Forms 5 and 6 give the same 10 differences.

Round 21 (attempts so far: 8): the form in `CharacterTuNearMisses/round21-misses.patch` has 760 / 760 bytes and no
difference outside the relocation fields. It is not selected because of the string pool order; see
`CharacterTuNearMisses/README.md`.
