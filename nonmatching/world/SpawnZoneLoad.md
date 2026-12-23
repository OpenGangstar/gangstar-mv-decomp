# SpawnZone::Load research

Inactive source for `_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE` (0x32e72c, 300 bytes).
No credit. Uses the SpawnPoint.cpp class views plus:

- the STLport `resize`, `insert` and `erase` members quoted in the source. The fill insert
  ends in retail's `_M_fill_insert_aux.clone.9`, called with (position, count, &value)
- a `std::basic_string` over `_String_base` for the zone name, whose assignment calls
  `_M_assign(text, text + strlen(text))`
- `vector3d::operator=`, field by field, and an `aabbox3d(const vector3d&, const vector3d&)`
  constructor
- `SpawnPoint::Load(const Structs::SpawnPoint&)`
- the level record: `name` +4, `kind` +76, `unknown84` +84, `unknown88` +88,
  `boxMax[3]` +92 and `boxMin[3]` +104, all integers

Measured diff: 296 code bytes against 296, 46 normalized lines. The instructions agree;
the differences are registers in the resize call (retail keeps the vector's finish in r1
and its size in r3; this source uses r3 and r2), the store order of the box fields, which
follows from those registers, and the order of the switch blocks (retail: cases 8, 3, 5, 6,
16, 17; this source: 8, 5, 6, 3, 17, 16).

## Attempts (5)

1. Box from an aabbox3d of six integers, case 8 in numeric order.
2. Two vectors copied into the box, case 8 first, overflow branch first in the insert:
   fixes the branch direction of the insert and the first switch block.
3. Six separate field assignments: smaller, wrong.
4. Box from two vector temporaries.
5. **Kept:** as 4 with `vector3d::operator=`: fixes the registers of the box values.

## Next hypothesis

GCC gives the finish pointer and its integer copy separate registers here. Retail uses one.
SpawnPoint::Load has the same problem with its switch block order (see SpawnPointLoad.md).
