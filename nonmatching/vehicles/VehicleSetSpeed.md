# Vehicle::setSpeed (matched, earlier partial reconstruction)

> Matched in `src/game/vehicles/Vehicle.cpp` (unit `tu-vehicle`) with the sixth form, counting the three probes below.
> `VehicleSetSpeed.cpp` and the text below are the earlier state, kept for reference. What closed it:
>
> - The final clamp takes the lane limit by reference (`smaller(lanes, lane)`). With plain comparisons the compiler
>   knows that the limit is at least 1 and threads the jump, which retail does not do.
> - The lane count keeps its two arms in the order "not zero, zero". Both arms are predicted at 50 percent, and the
>   first edge decides which block follows.
> - Each arm reads its vertices through an inline helper with the region and the index; no shared index pointer.
> - The product of speed and front is a named vector, and the copy of the body velocity goes through a
>   constructor, so that both parts are loaded before the first store.
> - The region is read before the triangle: the neighbour lookup uses the member, the local for the triangle comes after.

- Symbol: `_ZN7Vehicle8setSpeedEv`, retail 0x347988, 980 bytes.
- Decoded so far:
  - Lane count comes from `PhysicAttributes::s_neighborsWrongWay`, read as `>> 6`.
  - Speed comes from `getSpawnInitialSpeed(0)`, or from the saved value when flag bit 29 is set. When state is 6, speed is 0.
  - The body's linear velocity is set and copied to +0x134.
  - The lane-offset projection reads heightmap vertices from `s_heightmapPosition` as shorts, scaling x and y by 4, indexed through `s_heightmapIndex`. Retail has the WCH-style duplicated wrong-way and right-way arms.
- Best probe: about 340 normalized lines differ. The differences are register choice for `front` and the speed temporaries, the placement of the `state == 6` and flag blocks, and the body pointer being loaded before the multiplies.
- Probes tried: a single merged arm, duplicated arms, and an unsigned lane shift with a `__builtin_expect` hint.
