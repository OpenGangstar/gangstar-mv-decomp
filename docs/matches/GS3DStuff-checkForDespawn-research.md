# GS3DStuff::checkForDespawn (0x291dec, 956 bytes): research history

## Update 2026-12-25: matched (round 34, r34-w8; 3 attempts in this visit, 26 in total)

The exact source is in `src/game/rendering/GS3DStuff.cpp`. All forms were compiled in the small file first; the last one was then
ported into the unit without a change of its logic and is exact there too.

| Attempt | Change against attempt 23 | Bytes | Different |
|---|---|---|---|
| 24 | `hasFlag(0x1000)` in the last condition | 956 | 14 |
| 25 | two `if` statements, the distance test apart from the type tests | 956 | 50 |
| 26 | `bool outside` holds the 0x1000 test, then the distance test; `if (outside \|\| type tests)` | 956 | 0 |

"Different" is the object comparison. All 148 selections of the unit are exact after linking.

### Causes

- **GOT offsets of `s_type` and `s_player` (r6/r7).** They depend on how often the type tests at the end run compared with the distance
  block. In attempt 23 the type 18 test has frequency 505 and `s_player` wins. In attempt 24 it has 892 and in attempt 26 it has 1742,
  and `s_type` wins.
- **Registers of the distance block.** `distanceSquared` gets retail's r8 only when the distance block is cold enough. With frequency 1010
  its priority (359) is above that of the position address (293). Attempt 24 raised the block to 1784, and the order turned round (300 against 569).
- Both hold when the 0x1000 test and the distance test are joined in a variable. The distance block then keeps 1010, because the
  flag test has the 29 percent of the call estimate, and the type tests start from the join, with 1742.
- **Block order.** The simulator showed that retail's order does not depend on the frequencies of the type tests in the range 360 to 2473.

### What is inferred

The type of `marked`, its two comparisons with zero, and the variable `outside` are inferred from the branch estimates. So are the names
`exploded`, `attached`, `driver`, `flag140`, `flag4a1`, `level`, `getObjectFlags` and `hasObjectFlag`.

# Earlier notes

The form names below refer to a small file, `GS3DStuffProximityDespawn.cpp`, which was removed after the match.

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

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkForDespawn` (0x291dec): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 956/956, 55 differing bytes.

## checkForDespawn, round 29 (2026-12-25): three forms, 9 attempts in total, parked

A small file with only the classes that the function needs gives the same bytes as the unit, so forms can be tested without it.
The kept form is still attempt 5. New facts:

- `m_mayhemDisabled` (+0x1c) is a pointer; GS3DStuff::forceDespawn(int) proves it. Attempt 7 is attempt 5 with the pointer type:
  the same bytes, because the joined value of the two driver tests keeps its 39 percent.
- Attempt 8: `(m_flags & 0x80) || hasAnyFlag(0x810)` and the explosion test nested in the isVehicle branch. 952 bytes.
  **All registers of both pairs are retail's**, but the second flag test and the last distance block move out of line.
- Attempt 9: attempt 5 with only the nested explosion test. 964 bytes, the isVehicle block moves in front of the driver tests.

So the explosion test has to stay in the joined condition, and the first flag test needs a probability between 0.333 (registers) and
0.5 (block order; 0.5 puts the second flag test out of line). Attempt 5 gives 0.137, attempt 4 gives 0.28. The distance block must fall from
687 to below 529: one more early return with 39 percent among the driver tests would do it (462).

## checkForDespawn, round 30 (2026-12-25, r30-w4): five forms, 14 attempts in total, parked

All forms were compiled in a small file with the unit's `vector3d`; attempt 5 gives the known 956 bytes with 55 different there.
In all four the two driver tests stand in an inline helper that starts with `if (!driver) return false;`:

```cpp
static inline bool isDriverNeeded(const Character* driver)
{
    if (!driver)
        return false;
    if (driver->m_mayhemDisabled && !driver->hasFlag(0x800))
        return true;
    return driver->hasMovementFlag(0x10000) && driver->m_sceneNode && (driver->m_sceneNode->flags11c & 1);
}
```

This is the missing early return: the GOT offsets of `LevelObject::s_type` and `Player::s_player` get retail's r6 and r7 in attempts 10 and 13.

| Attempt | First flag test | Size | Differing bytes | Result |
| --- | --- | --- | --- | --- |
| 10 | inline helper: `if (hasFlag(0x80)) return true; return (m_flags & 0x810) != 0;` | 956 | 444 | only two things left: flags and mask are swapped (r2/r3), and the block that returns the object stands 76 bytes too early, directly after the guard |
| 11 | as 10 with `m_flags & 0x80` | 952 | 683 | flags and mask right, the second flag test moves out of line (first test 50 percent) |
| 12 | `hasFlag(0x80) \|\| isTemporary()` with two `hasFlag` tests | 918 | 572 | the two tests are not merged into 0x810 |
| 13 | `const bool marked` as in attempt 5 | 956 | 671 | the block for type 8 moves in front of the vehicle block |

What is needed for the first test: the jump to the body with 33 to 50 percent, and the second test must go to the body with more than 50
percent. Attempt 10 has 28 percent (opcode estimate) and 15 percent. The opcode estimate (28) together with a call in the block of the second
test (71) would give 48.8, but every small helper is inlined before the estimates are made, so the call is not there. No form for
this is known.

Attempt 14: the test `hasFlag(0x80) || hasAnyFlag(0x810)` in place, where `hasAnyFlag` is an inline member template with an
`extern template` declaration, so that it is still a call when the branches are estimated. 952 bytes, 705 differing. The first test
has 28 percent and the second one 50: GCC finds that the member has no side effects, and such a call does not count
for the call estimate.

## checkForDespawn, round 31 (2026-12-25, r31-w3): two forms, 16 attempts in total, parked

Both in a small file (attempt 5 gives the known 956 bytes with 55 different there) and with `isDriverNeeded` from round 30.

| Attempt | First flag test | Size | Differing bytes | Result |
| --- | --- | --- | --- | --- |
| 15 | `const bool temporary = (m_flags & 0x810) != 0; const bool marked = hasFlag(0x80);`, then `temporary \|\| marked` | 950 | 613 | the 0x810 test comes first; GCC keeps two branches (29.0 and 37.8 percent) |
| 16 | the same with `temporary \| marked` | 956 | 444 | one branch in the trees (39 percent), split at expand; same result as attempt 10 |

Attempt 15 shows how the estimates combine: the first test gets the call estimate, because the body starts with the call of `isCop`; the last test gets
the early return estimate (61), because its false edge goes to the return. For the first test only 28 and 61 percent together (37.8) or
39 percent alone lie in the window of 33.3 to 47.6 percent (block reordering needs a difference of a tenth). Both would need
the first test's own edge to go to a return block, although retail runs the second test there. The second test also has to stay above 50 percent.
That makes at least 67 percent for both together, and the joined forms give 39. Not worth another flag spelling without a new idea for this.

The registers of the GOT offsets are right in both forms, which confirms `isDriverNeeded`.

## checkForDespawn, round 32 (2026-12-25, r32-w5): one form, 17 attempts in total, parked

Attempt 17, in a small file (attempt 5 gives its known 956 bytes with 55 different there), with `isDriverNeeded` from round 30:
`hasFlag(0x80) || (!s_keepTemporary && isTemporary(object) > 0)`. `s_keepTemporary` is a static flag that is never written, so GCC removes the test, but only
after the branch estimates. `isTemporary` returns int. 912 bytes, 662 differing; not kept.

- The flag does what it should: the first test keeps 28 percent and the block of the second one falls from 7200 to 3600.
- The comparison with zero is folded before the estimates here, so the second test has 50 percent instead of the 63 that the comparison would give together with the call and return estimates.
- The body of the function falls to 1800, `player` takes r6, and the offset of `s_type` goes to r8. So a lower frequency for the second test alone is not
  the answer: the body must stay as warm as in attempt 10.

After jump threading the second test of a joined value has (joined - first) / (1 - first). With 28 percent for the first test and 39 for the joined value
that is the 15 percent of attempt 10. A second test above 50 percent needs a joined value above 64.

## checkForDespawn, round 33 (2026-12-25, r33-w7): six forms, 23 attempts in total, parked

The kept form is attempt 23 in `GS3DStuffProximityDespawn.cpp`: 956 of 956 bytes, **50 differing bytes** in the small file. The flags and the 0x810 mask now have retail's r3 and r2.
Called functions compared with retail (attempt 5, the same calls): 41 of 41. All forms were compiled in the small file.

| Attempt | First flag test | Driver tests | Size | Differing bytes | Result |
| --- | --- | --- | ---: | ---: | --- |
| 18 | `bool marked = (m_flags & 0x80) != 0; if (!marked && (m_flags & 0x810)) marked = true; if (marked)` | `isDriverNeeded` | 956 | 601 | **both register pairs are retail's**; the block that returns the object stands directly after the flag tests |
| 19 | as 18, second test `getFlags(0x810) > 0` | `isDriverNeeded` | 952 | 683 | the body has frequency 3898, below the second test (5000), so the second test moves out of line |
| 20 | as 19, with the second test in a nested `if` | `isDriverNeeded` | 952 | 700 | flag tests right; the return block comes too late |
| 21 | as 20, `int marked`, `if (marked > 0)` | `isDriverNeeded` | 956 | 666 | return block right; the block for type 8 comes too early |
| 22 | as 19, `int marked`, `if (marked > 0)` | `isDriverNeeded` | 956 | 666 | the same bytes as 21, but the body keeps 6334 |
| 23 (kept) | as 22 | in place, as in attempt 5 | 956 | 50 | block order right; only the GOT offsets of `s_type` and `s_player` are swapped (r6/r7) |

New facts from the dumps:
- A `marked` variable that also feeds the join (`marked` stays, or becomes 1) is used twice. GCC therefore does not fold it into the first jump, and `ifcombine` cannot merge the two
  masks into 0x890. The first test then has 50 percent, which gives the flags r3. The estimates 28 and 29 percent are gone.
- The second test must have more than 50 percent, otherwise block reordering starts the next trace with the return block. `> 0` on an int gives 73.
- The body needs a frequency of at least 5794 (its edge to the vehicle test must reach 5000), otherwise the block for type 8 gets a higher priority. `marked > 0` gives 6334.
- What is left: the block that computes the distance must be colder than the test for type 18 (503 now, attempt 23 has 655), but it must also be reached before the block for type 8.
  Block reordering does that when the distance block has at least 500, or when the edge into it is stronger than the edge into the `isInAVehicle` block (434 now).
  `isDriverNeeded` makes it 237 with an edge of 376: the registers are right and the order is wrong.
- With a body of about 8050 (first test 50 percent, second 61, no joined value) and one more early return among the driver tests, both conditions hold (about 560 against 640). That needs a first block of the body
  without a call that counts for the estimate. No form for this is known.
