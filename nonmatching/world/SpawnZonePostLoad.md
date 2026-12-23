# SpawnZone::PostLoad (0x32ed18, 712 bytes)

Source: `SpawnZonePostLoad.cpp`, measured in `tu-spawn-point`.

Best result: 684 code bytes against 708, 157 normalized lines. The block order, the calls and
the kind tests match.

What it does: zones of kind 6, 17 or 5 collect the placed spawn points of these kinds inside
their box, zones of kind 16 collect all placed points of kind 16, and all other zones take their
points from the height map (`FillPointsFromZone`). Then `points` gets a pointer to each entry.

What is left: retail keeps two more stack addresses in registers or spill slots, those of
`info.rotation.X` and `info.rotation.Y` (sp+0x44 and sp+0x48), and uses them for the zero stores
and the rotation copy. Its frame is 0x64 against 0x5c, and the spill slots follow from that.

| Form | Code bytes | Normalized diff lines |
| --- | --- | --- |
| inline predicate and inline add helper | 668 | 399 |
| the same with the position copied before the box test | 680 | 400 |
| the same with the predicate inverted | 680 | 395 |
| conditions and point record written in place (kept) | 684 | 157 |
| kept form with an inline rotation setter through a pointer | 684 | 157 |

- The kind tests are written 17, 6, 5: GCC swaps the first pair, and retail tests 6 first.
- `inside &= a && b;` per axis gives retail's `ands` and `tst` in the box test.
- The zeroed record comes from a constructor that clears the whole object.

Next hypothesis: a constructor or assignment of `quaternion` that touches X and Y separately.
