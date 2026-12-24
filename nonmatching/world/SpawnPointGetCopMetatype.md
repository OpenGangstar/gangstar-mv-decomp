# SpawnPoint::_getCopMetatype(int) const (0x32c568, 164 bytes)

Source: `SpawnPointGetCopMetatype.cpp`, measured in `tu-spawn-point`.

Best result: 160 code bytes against 160, 15 normalized lines, all of them block placement.
The compare order, the four copies of the spawn-constant load and the shared random block
match. Retail keeps the shared `kind == 5 ? 0x3b : -1` tail in the level 3 block and puts the
return after the random block; here the tail is in the level 5 block and the return after
`0x3d`.

| Form | Code bytes | Normalized diff lines |
| --- | --- | --- |
| early returns in each case, `return -1` at the end | 168 | 26 |
| `result = -1`, else-if chain in each case (kept) | 160 | 15 |
| early return for the random pair only | 164 | 25 |
| kept form with the cases in the order 5, 4, 3, default | 160 | 15 |
| early returns with an explicit `else return -1` | 176 | 27 |
| `result` assigned in every branch | 176 | 27 |

## Round 21 diagnosis

Retail keeps the shared `kind == 5` tail after the case 3 block and the return after the random block. Changing
one or two branch probabilities in the bbro simulator did not give retail's order, so the cause is probably
the order of the predecessor edges and not the predictions. No form was found.

Free recheck 2026-12-25 (not counted): `SpawnPointGetCopMetatype.cpp` in today's `SpawnPoint.cpp`: 164/164, 56 differing bytes.
