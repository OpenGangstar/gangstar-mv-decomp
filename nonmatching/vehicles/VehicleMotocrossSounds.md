# Vehicle::InitMotocrossSounds (matched, earlier near miss)

> Matched in `src/game/vehicles/Vehicle.cpp` (unit `tu-vehicle`) with the fifth form. The rpm fields are assigned in the
> order of the sibling functions: `idleRpm`, `maxRpm`, `rpmRange`. The scheduler moves the store of `idleRpm` to
> the end, so the order in the listing is not that of the source. `VehicleMotocrossSounds.cpp` and the text
> below are the earlier state, kept for reference.

- Symbol: `_ZN7Vehicle19InitMotocrossSoundsEv`, retail 0x34a6f0, 424 bytes.
- Source: `VehicleMotocrossSounds.cpp`. It follows the same CarSoundSettings pattern as the EXACT InitHeliSounds, InitSpeedBoatSounds, InitBoatSounds and InitSwampBoatSounds in unit `vehicle-heli-sounds`.
- Every stored value and offset agrees with retail, including the literal 13500 for both upper RPM slots and the startup sound 1616 / 100.0f.
- Ours is 4 bytes shorter (one fewer literal-pool word) because of a different register allocation in the header:
  - Retail loads 13500 first into r2 and keeps it in sl for maximumRpm and both upper slots.
  - Ours keeps 3000 in fp and stores maximumRpm from r1.
- Variants tried:
  - Literal vs member maximumRpm.
  - `settings->maximumRpm` for the upper slots.
  - A member reload for the upper slots.
  - Moving the `m_load = 1` store. This reached 28 normalized lines of difference, but the store order is then wrong.
