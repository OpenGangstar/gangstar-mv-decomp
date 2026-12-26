# TU rollout batch 40

The fortieth batch, after [batch 39](tu-batch-39.md). It adds 2 functions (1,020 bytes) to 2 existing translation units. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2c5c40` | `Weapon::AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int)` | Weapon.cpp | 768 |
| `0x36aaf0` | `CarSounds::UpdateRumbleSound()` | CarSounds.cpp | 252 |

## How they were matched

Both functions had been parked as near misses. The saved versions were rebuilt with compiler dumps, and the cause of the differences was read
from them. Each then matched with the first new version. The histories are in
[the note on UpdateRumbleSound](CarSounds-UpdateRumbleSound-research.md) and [the note on AOEDamage](WeaponAOEDamage-research.md). The
functions that stay open have their new results in their notes under `nonmatching/`.

**Neither function contains statements that only steer the compiler.** `CarSounds::UpdateRumbleSound` has the form of the matching West Coast
Hustle function. `Weapon::AOEDamage` no longer needs the `__builtin_expect` hint of its saved version, and follows the style of the matched
`Character::AOEDamage`. The names of its local `type` and of the member `unknown6e4` are ours.

With `UpdateRumbleSound` in the file, `SoundFade::InitFadeGains` no longer needs an inferred local that kept two instructions in order. It is
removed, and the function still has retail's bytes.

## Findings that the matches proved

- At 50% on both edges, block reordering takes the arm that comes first in the source. A simulation on the graph of a saved form keeps that
  form's order of the arms, so it can wrongly rule out a form with the arms exchanged (`UpdateRumbleSound`).
- A joined `&&` condition with calls and class temporaries is stored in a flag. Jump threading then gives only the first block of the arm the
  frequency of the real path, and the later blocks keep the estimate of the flag (`AOEDamage`).

## Totals

The 2 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 39.
`record` verified 8,012/8,016 game functions, 898,334/915,850 code bytes (98.09%) and 256/67,204 data bytes, with no mismatches.
