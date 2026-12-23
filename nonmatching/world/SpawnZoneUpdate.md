# SpawnZone::Update (0x32f200, 212 B), nonmatching

Source: [SpawnZoneUpdate.cpp](SpawnZoneUpdate.cpp), a fragment for `src/game/world/SpawnPoint.cpp`.
Measured in a copy of that file with the flags of `tu-spawn-point`, on the object only.

Best form (5): 216 of 212 bytes, 152 bytes different. The loop body has retail's instructions
apart from register names.

- The visible point vector is at +76, the delay short at +36, the zone kind at +40 and the
  metatype byte at +44.
- Retail reads the owner's type through `p ? ldrb [p+44] : ldrb [44]`. This is no base
  conversion: the null test covers only the test for 204, as in
  `(owner && owner->metatype == 204) || owner->metatype == 205`.
- Separate tests for 204 and 205 keep the two compares. Otherwise they fold into a range check.

What is left:

- Retail lays out `kind == 17` as the fall-through path. Here the opcode and early-return
  heuristics give it 37.8 percent, and it needs at least 50.
- Retail gives the GOT base r6, before the point (r7) and the free-slot flag (r8). Here the loop
  frequency is higher, so the loop values are allocated first.

## Attempt count: 6 (limit 6)

| Form | Size | Bytes different | Change |
| --- | ---: | ---: | --- |
| 1 | 208 | 151 | worker world: empty first base of the owner |
| 2 | 224 | not recorded | worker world: polymorphic first base |
| 3 | not recorded | not recorded | worker world: separate tests for 204 and 205 |
| 4 | 224 | 173 | early return for a full zone |
| 5 | 216 | 152 | null test only for 204, positive nesting; saved |
| 6 | 220 | 158 | `switch (kind)` for the full zone, separate delay test |

Form 6 places the `kind == 17` path as retail does, but GCC then tests the inverted free-slot flag
with three extra instructions, and this and the counter swap registers.
