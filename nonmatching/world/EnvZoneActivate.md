# EnvZone::Activate (nonmatching)

`_ZN7EnvZone8ActivateEib`, 0x320fa4, 228 B. `EnvZoneActivate.patch` applies to `src/game/world/EnvZone.cpp`
(`git apply`), whose class view already has everything it needs. `EnvZoneMgr::Update` and `EnvZone::Load`, which
used to be in the same patch, are matched in `tu-env-zone`.

Object-level comparison of r8-small, nothing linked: 228 of 228 bytes, 14 bytes differ outside relocations.
Attempts so far: 10 (8 by the first worker, 2 by r8-small), over the limit of six.

Only the registers in the player block differ: retail loads `Player::s_player` into r2 and builds the
offset 1416 in r3. An inline `isDriving()` on Player instead of a local pointer gives retail's
registers there (first form of r8-small), but with the plain `if (checkPlayer && ...)` the block
stays in line and the sound is held in another register (85 bytes). `__builtin_expect(checkPlayer, 0)`
moves the block out of line and swaps the two registers again.

Next idea: the plain condition with another reason for the block to be cold.

Free recheck 2026-12-25 (not counted): `nonmatching/world/EnvZoneActivate.patch` in today's `tu-env-zone`: 228/228, 14 differing bytes.
