# CarSounds::UpdateRumbleSound (0x36aaf0, 252 B)

Symbol: `_ZN9CarSounds17UpdateRumbleSoundEv`. Status: nonmatching after 6 attempts (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags).

The source is adapted from WCH `src/game/vehicles/CarSounds.cpp:219`. The best version is `CarSoundsUpdateRumbleSound.cpp`: 252/252 B with 38 non-relocation byte differences. Everything up to and including the `isSoundPlaying` call matches. The field offsets (+425..+452) and the callback slots are verified.

Remaining difference: placement of the out-of-line blocks.
- Retail order: the pitch division, then the playing branch (setVolume then setPitch), then the `InterpolateLinear` call.
- GCC places `InterpolateLinear` before the playing branch.
- Swapping the playing/not-playing branches fixed the branch sense, which took the diffs from 71 to 38.

These had no effect, or made it worse:
- Writing the volume as a ternary in either order, or as an if-assignment.
- Using a single volume variable.
- An early return after `play`.
