# Vehicle::setSpeed (partial reconstruction)

- Symbol: `_ZN7Vehicle8setSpeedEv`, retail 0x347988, 980 bytes.
- Decoded so far:
  - Lane count comes from `PhysicAttributes::s_neighborsWrongWay`, read as `>> 6`.
  - Speed comes from `getSpawnInitialSpeed(0)`, or from the saved value when flag bit 29 is set. When state is 6, speed is 0.
  - The body's linear velocity is set and copied to +0x134.
  - The lane-offset projection reads heightmap vertices from `s_heightmapPosition` as shorts, scaling x and y by 4, indexed through `s_heightmapIndex`. Retail has the WCH-style duplicated wrong-way and right-way arms.
- Best probe: about 340 normalized lines differ. The differences are register choice for `front` and the speed temporaries, the placement of the `state == 6` and flag blocks, and the body pointer being loaded before the multiplies.
- Probes tried: a single merged arm, duplicated arms, and an unsigned lane shift with a `__builtin_expect` hint.
