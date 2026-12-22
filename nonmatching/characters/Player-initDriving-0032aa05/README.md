# Player::initDriving(bool): nonmatching (GOT row)

- Target: `_ZN6Player11initDrivingEb`, Miami Thumb 0x32aa05, 320 bytes.
- Mode: `miami_got_generic_v1`. The GOT global is `CHudManager::s_hudManager`.
- Source: `PlayerInitDriving.cpp`, adapted from WCH `PlayerTest.cpp:1976`.
- Layout: Player = PlayerInterface (vptr, slots 33/34) + Character at +4. Player fields are at 0x704, 0x710, 0x715 and 0x79c.
- Flags: Miami Thumb set plus `-fno-rtti`.

## Status

The `--measure` result is `obj_size=320` against `retail_size=320`, with `non_reloc_diff=55`. Remaining differences:

1. Cold-block order:
   - Retail: stopAiming, aimState=4, HUD activateScreen, then the `drivenVehicle == 0` branch.
   - Compiled: the `drivenVehicle == 0` branch is placed before activateScreen.
2. Minor scheduling of `adds r0, r7` in the playAnimation call setup.

## Attempts (pool round 2026-12-15, worker audio)

1. WCH early-return structure, which had the Player field base off by 4.
2. Corrected the layout.
3. `if (drivenVehicle) {...} else {...}`.
4. `__builtin_expect` on the stateFlags 0x10000 test. This gave the hot path as in retail.
5. `__builtin_expect(!isInCinematic(), 0)` around activateScreen. This is the current best.
6. `isInCinematic() == false` without expect. This regressed.

## Next hypothesis

Retail gives the activateScreen block a higher frequency than the `drivenVehicle == 0` branch, but still under 50%. Look for a weaker predictor than `__builtin_expect` (1%) for the cinematic test, or one that lowers the null-vehicle branch further.
