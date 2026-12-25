# SpawnZone::Update (0x32f200, 212 B) research

## Update 2026-12-25: matched (r32-w4, attempts 8 to 11)

`src/game/world/SpawnPoint.cpp`, unit `tu-spawn-point`: `_ZN9SpawnZone6UpdateEi`, linked and exact with the unit's flags unchanged. The other
52 selections of the unit stay exact. 11 attempts in all, 4 in this visit.

| Form | Change | Size | Bytes different |
| --- | --- | ---: | ---: |
| 8 | the condition in a bool that is set in two steps (`canUpdate = hasFreeSlot; if (!canUpdate) canUpdate = kind == 17;`) | 216 | 180 |
| 9 | `if (!hasFreeSlot) switch (kind) { case 17: break; default: return; }` | 224 | 201 |
| 10 | form 9 with a non-const `hasFreeSlot` | 216 | 183 |
| 11 | two separate statements at the top, and a plain `if (!hasFreeSlot && kind != 17) return;` | 212 | exact |

The cause was in the first statements and not at the `kind == 17` test. All earlier forms had `if (IsForceRespawn()) ... else if (spawnTime > 0)`.
The source has two separate tests:

    if (IsForceRespawn())
        spawnTime = 0;
    if (spawnTime > 0) { ...; return; }

GCC estimates the block frequencies while every path still runs through the second test, so only 36.6% of the calls reach `HasFreeSlot`. Later
it sees that the time is 0 after a forced respawn and threads that path past the test, but it does not correct the frequencies behind it. The
entry block is then about as frequent as the loop (6674 against 9550 of 10000; 1442 in form 10). This gives the GOT base a higher
priority than the point (r6 and r7) and puts the `kind` test in line, although it still has 37.8%.

Other results: a one-case `switch` has 61% in the profile pass, but the RTL expansion gives it 29% again. A `const bool` that is tested with
`!` leaves an `eors` with 1.

The rest of this file is the older history. It refers to a source file that has been removed.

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

## Round 21 (r21-d23)

The saved form was recompiled unchanged: 216 of 212 bytes, as recorded. No changed form was compiled.

- GCC predicts `kind == 17` at 37.8% (opcode heuristic 28% combined with the early return at 61%).
  Retail places that block as the fall-through, which needs at least 50%.
- The allocator serves the loop flag before the GOT base. Retail has the GOT base in r6, the record in r7
  and the flag in r8, so its loop is colder, or its spawn block after the loop hotter, than ours.
- Retail places the `spawnTime` decrement directly before the shared return and the spawn call last.

Ideas with low confidence: a one-case `switch (kind)`, or a done flag in place of the `break`, which makes
the spawn block part of the loop. No complete proposal. Attempts used: 6 of 6.

Free recheck 2026-12-25 (not counted): `SpawnZoneUpdate.cpp` in today's `SpawnPoint.cpp`: 216/212, 152 differing bytes.

## Round 29 (r29-w7, 1 attempt, 7 in total)

With all other probabilities as they are, the block order simulator gives retail's order when `kind == 17` has 50% to 61%. Nothing
else has to change for the order.

Attempt 7 put the test into an inline helper with a one-case `switch`, to avoid the opcode heuristic. GCC turns the switch into the same
comparison before it predicts branches, and the test gets 28%: 216 of 212 bytes, 150 different. The colder loop moves the free-slot flag
to r8 and the constant 44 to sl, as in retail. The other four are exchanged in pairs: retail has the zone in r4, the delay and the loop counter in r5,
the GOT base in r6 and the point in r7; this form has r5, r4, r7 and r6.

A comparison that is stored in a bool with two uses is not folded into the branch, and has no opcode heuristic (this matched
AmbulanceSideMission::pickUp). With the early return it would give 61% here. No second use of `kind == 17` is visible in
retail's code, so this was not compiled.

## Round 30 (r30-w5): nothing compiled, still 7 in total

An object of the whole function with an empty destructor, which matched `SpawnZone::HasFreeSlot` and `NPC::debug`, only removes the early return
heuristic. Here that leaves 28% for `kind == 17`, further from the needed 50% to 61%. By the heuristics of GCC 4.4 the opcode heuristic can
only be outweighed when the arm that leaves the function has a call when branches are predicted: with the call alone 48.8%, with the early
return as well 59.8%. Retail has no code left from such a call. No form was justified.

## Round 31 (r31-w5): no form compiled, 7 in total

A test with five small functions shows that `goto`, `return` and leaving a `do ... while (0)` with `break` all get the same prediction in GCC 4.4.0:
the opcode heuristic with the early return, 62.2% for `kind != 17`. The C++ front end adds no prediction for `goto`, so a jump to the end does not
give the needed 50% to 61% for `kind == 17`. A stored bool with a second use would give 61%, but every second use that was considered leaves
a test or a register that retail does not have.
