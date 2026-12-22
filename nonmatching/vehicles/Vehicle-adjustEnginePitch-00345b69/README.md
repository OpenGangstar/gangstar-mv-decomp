# Vehicle::_adjustEnginePitch (`_ZN7Vehicle18_adjustEnginePitchEj`, 0x345b68, 596 B)

Status: nonmatching after 6 attempts (round 9, worker audio). Built with got-tools-v3 and `-fno-data-sections`.
Census kinds: GOTOFF-bss and PLT.

Best (the kept source): 604/596 B, 382 non-reloc diffs. Control flow and the libcall sequence match retail.

What the function does:
- Indexes `gameloft::vehicle::gear_profiles::profiles` (24-byte GearProfile entries: gear count, min/max pitch, shift drop, normalised shift-point table) by `gearProfile` (0x118).
- Sets `gearProgress` (0x11c) for the current gear (0x194): first and reverse gears, upper gears, or squared velocity / squared maximum velocity when the profile has no gears.
- Clamps it with `irr::core::clamp(gearProgress, 0, 1)`. Retail's control flow comes from the threaded `min_(max_(..))`.
- Sets `enginePitchSpeed` (0x1f8) = speed * 0.2f + pitch * maximumSpeed * 0.75 * 0.8f, floored at 0.
- Returns 1 - weight.

Header statics (`.bss` block 0xaa7d18..0xaa7e8c, 372 B): profiles[7], `glitch::ps::vHalf`, `gameloft::ai::{civ,cop,scripted}_vehicle`, then car0..bike2 (24 B each). The source reproduces their sizes as zero-initialised `used` statics. Their retail initial values (dynamic init) are not reconstructed, and the layout was never checked by a full tryunit run, because the function never reached `non_reloc_diff=0`.

Remaining differences:
- Register allocation and stack slots: frame 0x1c vs retail 0x14.
- Retail keeps `&profiles[idx]` in r7 and the maxPitch offset at sp+4, and rematerialises the profile address in the first-gear path.
- Ours keeps minPitch live in a callee-saved register.
- In the first-gear path retail reloads `shiftSpeeds[0]` and `gear` after the `gearProgress` store.

Tried:
- A local index instead of a reference: identical output.
- Re-reading `shiftSpeeds[0]` and swapping the shiftDrop/minPitch add: one more diff.
- An unused `min_` local in place of the clamp: dead code, removed.
