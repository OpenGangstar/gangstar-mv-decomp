# Character::setDestinationFromAIDestination (`_ZN9Character31setDestinationFromAIDestinationEP11LevelObject`, 0x30dd8c, 292 B)

Status: nonmatching after 6 attempts (round 7, worker audio). GOT generic mode (got-tools-v2). Census kinds: PLT (`__aeabi_fcmpeq`).

The semantics are fully decoded; the kept source is attempt 6, at 296/292 B with 212 non-reloc diffs.

Fields:

| Offset | Field |
|---|---|
| 0x450 | `hasDestination` (bool) |
| 0x514 | destination (Vector3) |
| 0x598 | faction |
| 0x670 | cached door side |
| Vehicle 0x280 | driver |
| Vehicle slot 59 (+236) | choose door for a character |

Retail vs ours:
- **Registers:** retail keeps `this` in r5 and `target` in r4; ours has them swapped.
- **Frame:** retail is 0x1c (GetPosition temp at sp+0, door at sp+12); ours is 0x24.
- **Door-side test:** retail tests `doorSide == 1` and `== 2` as separate compares with a constant side in r2, which looks like cross-jumped tails. Ours folds `!= 1 && != 2` into a range test.
- **Branch directions:** several differ; for example, retail puts the `isCharacter` check and `doorSide = 2` out of line.

Tried:
- A switch with a call per case: 332 B.
- Nested `if (doorSide != 1) if (doorSide != 2)`: 304 B. This gives separate compares, but the layout is still inverted.
- Inverted friendly polarity: 308 B.
- Explicit door scalars.
- An if/else-if first block: same result as attempt 1.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

- Retail copies the position member by member (load and store alternate, with offsets from `this`), as the assignment operator of
  `vector3d<float>` does. The saved source uses a plain struct, which gives a block copy and a larger frame. It should be rebuilt with the types of `Character.cpp`.
- The door side is the constant 1 or 2 on the two early exits, so the two tests must be separate (nested `if`), not one `&&`, which folds to a range test.
- Retail has the `isFriendly` result and `doorSide = 2` out of line and `chooseDoor` inline. The probabilities behind this were not worked out, so there is no proposal.

Free recheck 2026-12-25 (not counted): `CharacterSetDestinationFromAIDestination.cpp` in today's `tu-character`: 292/292, 195 differing bytes.
