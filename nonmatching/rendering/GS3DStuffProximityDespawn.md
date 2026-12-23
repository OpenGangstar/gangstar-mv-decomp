# GS3DStuff::checkForDespawn (0x291dec) and checkVehicleProximity (0x29033c), nonmatching

Sources: `GS3DStuffProximityDespawn.cpp`, with the class view in
`GS3DStuffOpenBodiesView.cpp`. Measured inside `tu-gs3dstuff`.

## checkForDespawn, retail 956 B, 6 attempts (limit reached)
The kept form is attempt 5: 956 B, 55 differing non-relocation bytes, 423 of
423 instructions. Size, frame and block order agree. Two register pairs are
swapped:
- `LevelObject::s_type` / `Player::s_player` GOT offsets: retail r6 / r7, ours r7 / r6;
- first test: retail has the flags in r3 and the 0x810 mask in r2, ours the reverse.

From the dumps of attempt 5:
- the GOT offsets have costs 11152 (`s_player`) and 11024 (`s_type`); the
  distance block (frequency 687) must become colder than the type-test block (529);
- the flags pseudo wins over the mask only when the second flag test runs with
  a probability below 0.667 (now 0.863).

| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 2 | 952 | 705 | `hasFlag(0x1000)` in the last condition |
| 3 | 930 | 598 | flag tests changed |
| 4 | 952 | 704 | `hasFlag(0x80) \|\| (flags & 0x810)` |
| 5 | 956 | 55 | `const bool marked` for the first test; kept |
| 6 | 952 | 720 | plain 0x80 test, pure `isCop`, explosion test nested: ifcombine merges the flag tests into 0x890 and the layout is lost |

## checkVehicleProximity, retail 892 B, 5 attempts
The kept form is attempt 5: 888 B, non_reloc_diff 676. Retail does not rotate
the vehicle loop and has two separate blocks that reload the vector (failed
range test, failed call). Attempt 4, with one combined condition, had the
retail loop order (868 B) but merged those blocks. Retail also places the
final `canBeEntered()` success path out of line.

Attempts missing from the tables have no recorded size.
