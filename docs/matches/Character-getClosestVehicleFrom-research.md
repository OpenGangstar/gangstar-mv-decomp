# Character::getClosestVehicleFrom(bool) const

Update 2026-12-25: matched (round 36, r36-w5, attempts 27 to 29, 29 in total). `_ZNK9Character21getClosestVehicleFromEb` (0x30cdbc, 588 bytes)
stands in `src/game/characters/Character.cpp`; the whole unit `tu-character` is EXACT. The earlier forms are in
`nonmatching/characters/CharacterTuNearMisses/README.md`.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 27 | form 26 with `LevelObject* closest`, and `object` in place of `car` wherever a `LevelObject` is enough; the result is cast on return | 584 | 170 |
| 28 | form 27 with `LevelObject*` as the return type, without the cast | 588 | 51 |
| 29 | form 26 with `Vehicle* closest` and `closest = toVehicle(car)`, where `toVehicle(LevelObject*)` is an inline downcast | 588 | 0 |

## Cause

Round 35 traced the frequency 533 of the `closest = car` block to the way GCC leaves SSA form. In form 26 that block holds no statement of its
own: `closest` and `closestDistance` are only PHI arguments, so the block disappears early. When GCC leaves SSA form it splits a new block off the loop
end for the two copies, and that block gets what is left of 9100 after all other edges are subtracted.

A statement that survives until then keeps the original block and its frequency of 67. The simulator needs less than 90. A pointer
conversion between two classes is such a statement: it costs no instruction, and GCC does not merge it with the earlier
`static_cast<Vehicle*>(object)`, because its operand is the base pointer of `car` and not `object`. A plain `static_cast<Vehicle*>(static_cast<LevelObject*>(car))`
was not tried; fold is expected to remove it.

Why 27 and 28 fail: with a `LevelObject*` the compare with the owner of the shape uses `closest` itself, so GCC may return the owner or a constant 0
in its place. The result then gets its own register (r0) and no longer shares sl with `closest`.

## Inferred source

`toVehicle`, `isAvailable`, `isOccupied`, `mayTakePoliceVehicle`, `isLastVehicle`, `getType` and the local `driver` follow from block frequencies and
operand order only. Their names are not known.
