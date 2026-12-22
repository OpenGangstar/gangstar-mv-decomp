# Character::getOutOfVehicle(bool, bool): nonmatching (GOT row)

- Target: `_ZN9Character15getOutOfVehicleEbb`, Miami Thumb 0x3159f1, 504 bytes.
- Mode: `miami_got_generic_v1`. GOT globals are `WeaponManager::s_weaponManager` and `Player::s_player`.
- Source: `CharacterGetOutOfVehicle.cpp`, adapted from WCH `Character.cpp:734`.
- Flags: Miami Thumb set plus `-fno-rtti -fno-short-enums`.

## Status

The `--measure` result is `obj_size=504` against `retail_size=504`, with `non_reloc_diff=168`. Instructions match apart from two differences:

1. GOT base register: retail uses r5, and the 0x584 flag offset goes in r6. The compiled output swaps them.
2. Cold-block order:
   - Retail: left-exit, showHighlight, else (reparentToWorld), current-player weapon lock, driver, removePassenger.
   - Compiled: left-exit, else, current-player weapon lock, removePassenger, showHighlight, driver.

## Attempts (pool round 2026-12-15, worker audio)

1. WCH order with an if/else that sets `animation` and `door`, then one reparent call. This gave 520 B: bb-reorder duplicated the tail.
2. Positive driver test.
3. Ternary animation and door.
4. One reparent call in each branch. This gave 504 B because crossjump merges the call as in retail.
5. `vehicle->driver == this`.
6. `driver` typed as `LevelObject*`. This fixed the `cmp r4, r3` operand order.

## Next hypothesis

The block order suggests different branch probabilities for the highlight and removePassenger tests. Two things to try:

- Express the highlight test through an inline bool accessor on the +0x14 object.
- Express the removePassenger test as `(stateFlags >> 25) & 1`.

Either one might also shift the GOT pseudo register choice.
