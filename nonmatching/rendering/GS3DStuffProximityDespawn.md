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

The kept form was measured again, unchanged, with the static initializer and
`.bss` layout of round 8, with and without `-fsigned-char`: still 956 B and 55
different bytes.

| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 2 | 952 | 705 | `hasFlag(0x1000)` in the last condition |
| 3 | 930 | 598 | flag tests changed |
| 4 | 952 | 704 | `hasFlag(0x80) \|\| (flags & 0x810)` |
| 5 | 956 | 55 | `const bool marked` for the first test; kept |
| 6 | 952 | 720 | plain 0x80 test, pure `isCop`, explosion test nested: ifcombine merges the flag tests into 0x890 and the layout is lost |

## checkVehicleProximity, retail 892 B, 6 attempts (limit reached)
| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 4 | 868 | not recorded | one combined condition |
| 5 | 888 | 676 | inline `isWithinRange(offset, range)`, door and speed tests in a nested `if` |
| 6 | 884 | 652 | the form of West Coast Hustle's matched function: one condition, a `vehicle` local, the end in an inline helper; kept |

Attempt 5 does not change with `-finline-limit` 72 to 90; attempt 6 was measured
at 80. Counting instruction mnemonics that
a diff marks, attempt 6 leaves 130 and attempt 5 left 204.

Attempt 6 settles the end of the function: from the test of `nearest` after the
loop, blocks and instructions follow retail, apart from the registers and stack
slots that the loop decides. The loop header is at the retail place too. Left in
the loop:
- retail compares with `__aeabi_fcmpgt(range, |delta|)`. Attempt 6 gives
  `__aeabi_fcmplt(|delta|, range)`; attempt 5 had the retail order, with the range
  passed to the inline `isWithinRange`. That helper together with the single
  condition has not been compiled;
- the second `isDoorClear` call follows the first directly in retail and in
  attempt 5, but is out of line in attempt 6;
- retail has two blocks that restore the previous nearest offset: one for a failed
  range or distance test (0x288), one that also reloads the vector after a failed
  call (0x20c). Attempt 6 has one with two entries;
- the player position's address is in a stack slot in retail, in sl in attempt 6.

Attempts missing from the tables have no recorded size.

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkForDespawn` (0x291dec): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 956/956, 55 differing bytes.

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkVehicleProximity` (0x29033c): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 884/892, 651 differing bytes.
