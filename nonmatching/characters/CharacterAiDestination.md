# Character::aiSetDestination(LevelObject*) (0x31c794, 280 B) - nonmatching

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
