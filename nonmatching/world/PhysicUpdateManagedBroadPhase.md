# PhysicAttributes::UpdateManagedBroadPhase research

Inactive source for `_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv` (0x2aa034, 2788 bytes).
No credit. The body is complete: it makes the same calls, the same number of times, as retail.
Ours ends at 0xaf4 (last listed offset) against 0xae0, 1280 listing lines against 1265. Long
runs of the per-wheel part agree instruction for instruction.

## Attempts (3)

1. Whole body with a shared helper for the "rests on the ground" test: the helper stayed out
   of line, and calls on a Character member object were devirtualised.
2. The test written out at both places, Player with Character as its second base, the three
   corners as b2Vec2 values before the stores: call sets agree.
3. **Kept:** STLport iterator comparison with a by-value `const_iterator`: slightly smaller,
   loops still rotated.

One further run stopped at a missing memset declaration and produced no object.

## Findings

- The first margin test differs from ContactFilter::ShouldCollide: here `distance >= 0`, there
  `margin + distance >= 0`.
- One `isVehicle` result in the per-wheel loop is unused in retail, and one `getBody` result in
  the car roof part.
- The function ends by clearing `numContacts`.

## Open

- Retail does not copy the header of the first pair loop and of the wheel height loop. It
  places the erase path before the loop test; ours is out of line.
- Retail keeps the player pointer and the pointer to its Character base (+4) separately; ours
  keeps only the second.
- Retail keeps the water height blocks next to the loop; ours moves them away.
- The frame has the size 292 in retail.
