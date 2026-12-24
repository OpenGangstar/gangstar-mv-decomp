# Boat::_updateWaterSound near miss

- Symbol: `_ZN4Boat17_updateWaterSoundEv`, retail 0x3369c4, 464 bytes.
- Best form: `BoatWaterSound.cpp`, about 78 normalized lines of difference.
- Decoded behaviour:
  - Gate: `speed > 2`, the driver is the player, the shape material is `PhysicAttributes::MATERIAL_TYPE_WATER`, and `getVelocity().Z < 0`. If the gate fails, the water sound (id 1639) stops.
  - Volume is `(speed - 2) / 16`, clamped to 0..1.
  - Pitch is 1.1 at full volume. Below 0.5 volume it is `excess * 0.3 * 0.125 + 0.7`. Otherwise it is `(excess - 8) * (1.1f - 1.0f) * 0.125 + 1`, where `1.1f - 1.0f` gives the retail constant 0x3dccccd0.
  - The inline `SoundManager::play` starts the loop. Then `setVolume(volume * getSfxVolume())` and `setPitch` run.
- Remaining differences:
  - Retail keeps a runtime `volume == 1.0f` test on the `0 <= x < 1` path, and a runtime `volume < 0.5f` test after clamping to 0. GCC removes both in every form tried.
  - Register allocation for excess and volume differs as a result.
- Forms tried:
  - The clamp as an if/else chain, with `<=` / `>=` / `>`, as glitch `core::clamp` (min_/max_ by reference), or as two ternaries.
  - The pitch tests ordered eq-first, lt-first, or as a default 1.1 with `!=`.

## Diagnosis, round 21 (2026-12-24, r21-d8): remaining difference corrected

The saved form does contain both runtime tests that the list above calls missing. What is left is the place of the `volume == 1.0f` test and, probably as a
consequence, the registers of `excess` and `volume` (r5 and r8 in retail, r6 and r5 here). After threading that block has frequency 0 in the saved form and
goes to the end. In retail it follows the clamp to 1, so it must have a frequency above 0.

Free recheck 2026-12-25 (not counted): `BoatWaterSound.cpp` in today's `tu-boat`: 464/464, 177 differing bytes.
