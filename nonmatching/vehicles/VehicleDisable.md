# Vehicle::disable near miss

- Symbol: `_ZN7Vehicle7disableEv`, retail 0x34e660, 344 bytes.
- Source: `VehicleDisable.cpp`, adapted from WCH Vehicle.cpp:4337. The Miami body differs from WCH:
  - The player exit condition is `isInAVehicle() || (Player+0x588 & 0x10000)`.
  - The animation call is (83, 1.0f, false, 6, 125, false).
  - The minimap follow is repeated.
  - The driver is despawned or ejected through Player vfunc +0x60.
- What matches: the call sequence, vtable offsets, GOT globals (Player::s_player, CHudManager::s_hudManager, GameObjectManager::s_gom) and constants.
- Remaining differences:
  1. Retail tests the 0x10000 bit with `lsls #15; bmi` in an out-of-line block, and passes the isInAVehicle register (r8) as enterMode's last argument. Ours materializes `flags & 0x10000` into sl and passes that instead.
  2. Retail tests `driver != 0` before `driver != character`, and puts both the despawn and the exitVehicle(true) bodies out of line. Ours compares against character first and inlines exitVehicle(true).
- Forms tried:
  - int, bool and literal last arguments.
  - A `bool driving = a || b` local.
  - A bitfield flag.
  - Nested if/else around the driver.
  - A non-null `asCharacter()` helper. This fixed the null-checked cast.

Attempts: at least 7 by the list above, over the limit of 6. No new form may be compiled without a ruling.
