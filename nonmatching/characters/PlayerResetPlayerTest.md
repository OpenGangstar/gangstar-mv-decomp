# Player::ResetPlayerTest(bool) (0x328974, 74 B) - nonmatching

Source: `PlayerResetPlayerTest.cpp` (externals: Character::resetCollisions).
Same size; everything matches except the argument-register setup order before the vtable +392
call (retail sets r1=83, r2, r3, then r0 last; ours sets r0 first).
Attempts (6): explicit Character* local, inline wrappers for both calls (changes prologue),
named up-vector local, dispatch through Character member, int instead of bool for `loop`,
inline wrapper only for the second call.
