# EnvZone::Activate (0x320fa4, 228 B)

## Update 2026-12-25: matched (r29-w5, attempt 11)

`EnvZone::Activate` is in `src/game/world/EnvZone.cpp`, unit `tu-env-zone`, and the whole unit is EXACT.

- The body belongs inside `if (!checkPlayer || !Player::s_player->isDriving()) { ... }`. With `||` its first incoming edge is the one
  without the player check, so the body stays in line and the player block goes to the end. The earlier forms returned early on
  `checkPlayer && ...` and needed `__builtin_expect` for that.
- The reload of the sound in the player block is not in the source. The body reads `ambientSound` before it sets `forceAmbient`, and
  partial redundancy elimination moves the read to the two edges that come from the player block.

The patch of the earlier near miss is removed. Everything below is history.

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
