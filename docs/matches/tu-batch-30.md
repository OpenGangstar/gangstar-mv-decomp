# TU rollout batch 30

The thirtieth batch, after [batch 29](tu-batch-29.md). It adds 15 functions (25,332 bytes) to 11 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x31a81c` | `Character::getProperty(int) const` | Character.cpp | 6392 |
| `0x337f40` | `Boat::UpdatePhysic(float)` | Boat.cpp | 6280 |
| `0x3199d4` | `Character::Update(int)` | Character.cpp | 3656 |
| `0x320318` | `DayTime::UpdateInfo()` | DayTime.cpp | 2332 |
| `0x34d7e0` | `Vehicle::Load(Structs::Vehicle const&)` | Vehicle.cpp | 1484 |
| `0x366594` | `StringManager::loadPackSheet(unsigned int, unsigned int)` | StringManager.cpp | 986 |
| `0x3b3cf4` | `RenderFX::UpdateInput(int, int)` | menufx.cpp | 840 |
| `0x2c707c` | `Weapon::shoot(Character*, bool)` | Weapon.cpp | 752 |
| `0x36a650` | `CarSounds::UpdateOffEngineSounds()` | CarSounds.cpp | 608 |
| `0x36a8b0` | `CarSounds::UpdateOnEngineSounds()` | CarSounds.cpp | 576 |
| `0x32dfe0` | `SpawnPoint::spawn()` | SpawnPoint.cpp | 468 |
| `0x365f78` | `StringManager::formatAmount(int, bool, bool) const` | StringManager.cpp | 452 |
| `0x2c7a2c` | `WeaponManager::getKeepWeaponsWhenBustedCost(WeaponInfos&)` | WeaponManager.cpp | 248 |
| `0x32f200` | `SpawnZone::Update(int)` | SpawnPoint.cpp | 212 |
| `0x344098` | `setupRenderLayer(glitch::scene::ISceneNode*, int) [clone .clone.1]` | Moto.cpp | 46 |

## How they were matched

These functions had been parked as near misses. Each was opened again: the cause of every difference was read from compiler dumps of the
saved source, and only then was a new form compiled, at most six in this visit. The history of each function is in its research note in
this folder. The functions that stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- A redundant test that GCC removes after the profile pass leaves no instruction, but the blocks behind it keep the lower frequency
  (`SpawnPoint::spawn`, `Character::Update`).
- Two separate tests instead of `else` or `else if` give the same control flow and other block frequencies (`SpawnZone::Update`, the two
  `CarSounds` functions).
- `const int x = call(); if (x > 0)` adds the estimate for a positive value to the estimate for a call and leaves the code unchanged
  (`Weapon::shoot`).
- GCC 4.4 reuses SSA names, and that decides the operand order of commutative expressions (`Boat::UpdatePhysic`).
- Reload rotates its scratch registers in source order. In a large `switch`, one reload with another register shows where a case stands in
  the source (`Character::getProperty`).
- String constants are written in the order in which the blocks are expanded. For `c ? A : B` the second string comes first
  (`DayTime::UpdateInfo`).
- An iterator `operator!=` written as `!(a == b)` stops GCC from copying the loop header (`setupRenderLayer`).

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments or the research notes mark it:

- Tests that leave no code: the second null test in `SpawnPoint::spawn` and the second test of `coverLocked` in `Character::Update`.
- Locals: the early read of the body in `Boat::UpdatePhysic`, the comparison with zero in `Weapon::shoot`, the pressed directions in
  `RenderFX::UpdateInput`, and the source path in `SoundFade::InitFadeGains`.
- Helpers without a retail symbol: `limitValue` (`Character::Update`), `isOwnedWeapon` and `getShopWeaponCount`
  (`WeaponManager::getKeepWeaponsWhenBustedCost`), `isNight`, `isSunLit`, `isAmbientBlending` and `getDiffuseScale` (`DayTime::UpdateInfo`).
- The written-out empty constructors of the allocator and the mesh iterator, and the empty `case 9` in `Vehicle::Load`.

Two `__builtin_expect` hints in `DayTime.cpp` were removed. The unit stays identical without them.

## Compiler flags

`tu-string-manager` changes. `-fno-data-sections` replaces `-fdata-sections`, because retail addresses the statics of this file from one
`.bss` base. `-fstack-protector` is new, because retail guards the path buffer of `loadPackSheet`. The other functions of the unit stay
identical.

## Totals

The 11 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 29.
`record` verified 7,950/8,016 game functions, 812,378/915,850 code bytes (88.70%) and 256/67,204 data bytes, with no mismatches.
