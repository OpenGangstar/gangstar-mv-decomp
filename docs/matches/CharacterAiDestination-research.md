# Character::aiSetDestination(LevelObject*) (0x31c794, 280 B) - matched

## Update 2026-12-25: matched

In `src/game/characters/Character.cpp` (`tu-character`). Attempts: 6 (2 in round 29).

The condition in the character branch is a call of `isDriving() const`, not the written-out flag and vehicle test. GCC does not inline
it early (the code would grow by 9), so the branch predictor still sees a call on both sides of `isCharacter(aiDestination)` and
gives 50% instead of 71%. That makes the `isDriving()` radius blocks hotter than the vehicle block, which is retail's order.

The late inliner then inlines only the first call. It accepts growth only for calls that count as hot, and in the dump of this
unit every call with a frequency of 0.096 or less is cold and every one of 0.136 or more is hot. The first call has 0.145, the one on
`this` 0.057, so that one stays a `bl`, as in retail.

A call through a non-const `Character*` picks the non-const `isDriving()` of this unit, which is inlined early and gives the old
frequencies (attempt 5, 117 differing bytes). `static_cast<const Character*>(...)` on the member did that too, so a named pointer to const is used.

## Earlier notes

Source: `CharacterAiDestination.cpp`. Externals: GameObjectManager::isVehicle/isCharacter/isMoto/isBoat,
Character::isDriving.
Same size and the same instruction set. Only block placement differs: retail emits the
isVehicle/isDriving radius blocks (900/225/62500) at +0x6a..+0x96, before the passenger-vehicle
block (flags 0x400, getVehicle, seat). Ours emits the vehicle block first and the isDriving
blocks at the end.
Attempts (4): base form; inverted isDriving; isCharacter inverted with the non-character chain
first (larger); inverted 0x400/getVehicle condition. Three forms gave identical bytes.

## Round 21 diagnosis (r21-d1; no new form compiled, attempts unchanged)

Frequencies of the saved form: `isVehicle` block of the non-character path 841, `isDriving` block 328 (39% of it), vehicle block 597. Traces
are started in order of frequency, so the `isDriving` blocks come last. Retail needs them above the vehicle block. With 841 before it, the
`isVehicle` test would have to give more than 71% to the `isDriving` side, or the vehicle block would have to be below about 330. No form found.

Free recheck 2026-12-25 (not counted): `CharacterAiDestination.cpp` in today's `tu-character`: 280/280, 107 differing bytes.
