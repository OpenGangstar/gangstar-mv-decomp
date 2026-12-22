# Character::finishedStopDriving(): nonmatching (GOT row)

- Target: `_ZN9Character19finishedStopDrivingEv`, Miami Thumb 0x315311, 328 bytes.
- Mode: `miami_got_generic_v1`. GOT globals are `WeaponManager::s_weaponManager` and `Player::s_player`.
- Source: `CharacterFinishedStopDriving.cpp`, reconstructed from retail. No WCH counterpart was found.
- Flags: Miami Thumb set plus `-fno-rtti`.

## Status

The `--measure` result is `obj_size=328` against `retail_size=328`, with `non_reloc_diff=37`. Remaining differences:

1. Cold-block order. Retail places the bit-30 clear block (0x315412) before the removePassenger block (0x31541a). The compiled output swaps them.
2. Register choice in the mobilize test: retail holds the reloaded `vehicle` in r2 and the 0x3fb offset in r3. The compiled output swaps them.

The hot path and every instruction otherwise match.

## Attempts (pool round 2026-12-15, worker audio)

1. Plain conditions. removePassenger and bit 30 stayed inline, and the mobilize test was inverted.
2. `__builtin_expect(…, 0)` on both flag tests and `__builtin_expect(slot31(), 1)`. This gave the current state.
3. Expect on bit 30 only. removePassenger went back inline.
4. removePassenger in an inline member. No change.
5. Bit-30 clear in an inline helper. No change.

## Next hypothesis

The cold-block order is a bb-reorder tie between two equally predicted blocks. One option is to give bit 30 a weaker unlikely prediction than removePassenger, for example a predictor that combines with the call heuristic. Another is an extra condition on the removePassenger path.
