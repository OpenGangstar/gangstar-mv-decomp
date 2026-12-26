# CarSounds::UpdateRumbleSound (0x36aaf0, 252 B)

## Update 2026-12-26 (round 50): matched

EXACT and selected in `tu-car-sounds`. Attempts: 1 in this visit, 7 in total.

The matching source is the positive form of West Coast Hustle's `UpdateRumbleSound`: the conditions for playing in one
`if`, `stop` in its `else`, and the `!isSoundPlaying` arm first. It contains no inferred statement.

What decided it:

- The saved form left early after `stop`. That gave both range tests and the `isSoundPlaying` test the early return estimate (39%).
- In the positive form both range tests, `isSoundPlaying` and the throttle flag have 50%, and `load <= 0` has 27%. The setter arm (794)
  is then more frequent than the `InterpolateLinear` block (460), and block reordering places it first, as in retail.
- At 50% block reordering takes the arm that comes first in the source, so the test has to be `!isSoundPlaying` with `play` first. Round 19 simulated this form
  on the graph of the saved form, where the setter arm comes first, and therefore ruled it out.
- Prediction before the compile: retail's block order, simulated with 29% on the range tests (call estimate), 52.5% on `load > 0`
  and the two arms exchanged. The order came out as predicted; the estimates in the dump are the ones listed above.
- With this function in the unit, the inferred local `source` in `SoundFade::InitFadeGains` is no longer needed. It was removed and the
  whole unit stayed EXACT.

The sections below are older. The saved source they mention has been removed.

Symbol: `_ZN9CarSounds17UpdateRumbleSoundEv`. Status before round 50: nonmatching after 6 attempts (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags).

The source is adapted from WCH `src/game/vehicles/CarSounds.cpp:219`. The best version is `CarSoundsUpdateRumbleSound.cpp`: 252/252 B with 38 non-relocation byte differences. Everything up to and including the `isSoundPlaying` call matches. The field offsets (+425..+452) and the callback slots are verified.

Remaining difference: placement of the out-of-line blocks.
- Retail order: the pitch division, then the playing branch (setVolume then setPitch), then the `InterpolateLinear` call.
- GCC places `InterpolateLinear` before the playing branch.
- Swapping the playing/not-playing branches fixed the branch sense, which took the diffs from 71 to 38.

These had no effect, or made it worse:
- Writing the volume as a ternary in either order, or as an if-assignment.
- Using a single volume variable.
- An early return after `play`.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Retail has the playing branch before the `InterpolateLinear` block; the saved form has them the other way round. The
simulation gives retail's order when the `InterpolateLinear` edge has at most 21% (29% now). It also does so with
29% there if the two range tests of `rpm` do not both have 39% on the exit edge (29%, 50% and 61% work), as long as
the `isSoundPlaying` test stays at or below 47%.

The positive form of West Coast Hustle's Apple branch, with `stop` in a final `else`, changes the range tests to
values that work. In a snippet, however, the two-armed test then gets 50%, and the simulation fails with that.
No proposal.

Free recheck 2026-12-25 (not counted): `CarSoundsUpdateRumbleSound.cpp` in today's `tu-car-sounds`: 252/252, 38 differing bytes.
