# Vehicle.cpp translation-unit pilot

The first retail translation unit rebuilt as one source file, following the
one-file-per-retail-TU layout of gangstar-wch-decomp. `src/game/vehicles/Vehicle.cpp`
is unit `tu-vehicle` (layout `miami_tu_v1`, retail file symbol index 14083).

The retail Vehicle.cpp TU has 191 functions in `config/tu.tsv`. This unit holds
the 157 already verified: 46 per-function units were absorbed whole and six
were trimmed (vehicle-simple-queries 14, vehicle-queries 4,
vehicle-chase-sounds 1, vehicle-start-driving 1, vehicle-trivial-accessors 4,
vehicle-left-eject-animation 1). The remaining 34 functions stay open.

Every symbol was compiled with GCC 4.4.0 in one object, linked at its retail
address and compared with the pinned retail bytes by `python -m tools record`
(no mismatch). No inline assembly is used.

got-tools v3.7.5 adds two rules needed by the merged unit:

- A weak COMDAT function may be justified by a referring vtable declared as a
  data extra of the same TU (`comdat_referrers`). The vtable's linked bytes and
  relocations must equal retail word for word; padding must be zero, with no
  relocation or symbol. `_ZTV7Vehicle`, `_ZTV18EvVehicleDestroyed` and
  `_ZTV20EvVehicleDeactivated` are declared this way. They earn no data credit.
- The WarmUp family lock accepts the Item and NPC subset, so `Vehicle::WarmUp`
  moves into the TU unit.

Credit is unchanged: 5,234 of 8,045 game functions and 335,796 of 918,742
code bytes (36.55%). The pilot changes layout only.

## Strict aliasing check

The unit was compiled once without `-fno-strict-aliasing`, with the sources unchanged. `Vehicle::Stop` changed from 86 to 84 bytes and
`Vehicle::debug` had 29 differing non-relocation bytes. The flag stays.
