# Cross-game reuse batch 1: Weapon, HUD switches, Transformation

Forty Thumb game functions adapted from gangstar-wch-decomp
`69988911f45f44aa0abe5305ed57be7161e1d984` (MIT, see
[WCH-LICENSE](../../src/game/world/WCH-LICENSE.txt)). Each was selected
from pending Miami functions whose normalized symbol is a verified WCH
match and whose retail body loads no GOT or PC-relative literal. Every
symbol was compiled with GCC 4.4.0, checked in its object, linked at its
original address and compared with the pinned retail bytes by
`python -m tools record`. Calls use the existing `external_functions`
verification. Similar WCH behavior does not establish complete class
layouts, return enums or unwind metadata.

| Unit | Source | Symbols | Bytes |
| --- | --- | ---: | ---: |
| `weapon-accessors` | [WeaponAccessors.cpp](../../src/game/combat/WeaponAccessors.cpp) | 13 | 56 |
| `hud-walking-near` | [CWalkingHudNear.cpp](../../src/game/hud/CWalkingHudNear.cpp) | 4 | 122 |
| `hud-driving-show-cash` | [CDrivingHudShowCash.cpp](../../src/game/hud/CDrivingHudShowCash.cpp) | 1 | 32 |
| `hud-manager-hud-switch` | [CHudManagerHudSwitch.cpp](../../src/game/hud/CHudManagerHudSwitch.cpp) | 10 | 332 |
| `transformation` | [Transformation.cpp](../../src/game/characters/Transformation.cpp) | 12 | 326 |

## Miami differences from WCH

- `Weapon::shootFromCar` has an empty Miami body. Observed fields:
  clip size +0x3c, clip +0x44, range +0x48, cone +0x4c, damage +0x54,
  shoot frequency +0x58, dry shoot frequency +0x5c, ammo type +0x60,
  flags +0x64 (bit 2 two-handed), locked byte +0xa1.
- The HUD visibility state is a 64-bit word at `IHud+8`. The walking
  HUD near-car and near-shop bits are 0x20 and 0x04000000; the driving
  HUD cash bit is 0x2000 (WCH uses 0x8000). `CHudManager` stores its
  active HUD at +4, walking HUD at +8, driving HUD at +12, analog stick
  at +40, enter-car and enter-shop buttons at +72 and +76 and the radio
  button at +148. Miami's `CHudManager::walking` checks a null active HUD.
- `Transformation::Load` calls `LevelObject::Load(data, 0)` without WCH's
  factory lookup or material-ID check and stores the marker's material
  and triangle IDs as halfwords at +72 and +74. Plain vector and
  quaternion copies need member-wise assignment to avoid GCC's block
  copy. `Transformation`'s D0 destructor remains pending because a
  virtual destructor definition would emit additional symbols.

Partial dispatch structures model only the virtual slots used by these
bodies. Workers recorded MCP and listing context privately; proposed
Ghidra annotations are pending coordinator review.
