# AmbulanceSideMission::pickUp (0x2e2fac, 340 bytes)

## Update 2026-12-25: matched

All 340 bytes match with GCC 4.4.0, and the whole unit `tu-ambulance-side-mission` is exact. It took one attempt in round 29, the
eighth in total.

The condition for the end of the pick-up is stored in a bool, tested, and returned:

```cpp
bool done = pickUpTime <= 0;
if (done) { ... }
return done;
```

With two uses GCC does not fold the comparison into the branch before branches are predicted. The branch then has no sign heuristic,
only the call (29%) and the early return (61%), which give 39%. The delivered block becomes warmer than in the earlier forms and
block reordering places it before the pick-up block, while the pick-up block keeps the 29% that `&position` needs for r5. The
earlier notes looked for the cause in the pick-up test; it was in the timer test.

The byte at +0x3fb of the vehicle is a plain bool again, set by `immobilize` and cleared by `mobilize`.

## History before the match

Status: nonmatching, **6 of 6 attempts used, closed**. The best form is attempt 6: only r5 and r6 are exchanged. Source is in
AmbulanceSideMissionPickUp.cpp.

Best result: right size, every relocation matches. The instructions inside
each block match.

Retail lays out the blocks as: main path, the shared epilogue, the
delivered block (script 78, `mobilize`, `forceDespawn`), then the
pick-up block (script 79, `immobilize`, `enableCheckpoints`). GCC emits the
pick-up block before the delivered block.

These four forms all gave identical bytes:

- `if (timer > 0) return false;`
- `if (timer <= 0) { ... return true; }`
- the negated passenger test with the pick-up block first
- a single `delivered` result variable with if/else

Fifth attempt (worker r4-ui): the early return written as a nested test before
`__builtin_expect(passengerAboard, 1)`. The delivered block now comes before the pick-up block, as
in retail, and the size is 340 against 340. The frame is 80 bytes instead of 72, because the
inline `calculateTime`/`calculateMoney` position temporaries get separate stack slots and two of
their addresses are spilled. Next idea: keep that block order with the position temporaries of
the source in this folder.

## Attempt 6 (worker r13-regs)

Source: `AmbulanceSideMissionPickUp-attempt6.patch`, against `src/game/missions/AmbulanceSideMission.cpp`.
The vehicle byte at +0x3fb is set by `immobilize` and cleared by `mobilize`, so it is an "immobilized" flag. It is
read here through a getter that returns `int`, and tested with `> 0`.

340 bytes against 340, frame 72 as in retail, and all blocks are in retail's order. Of 152 lines of
disassembly, 26 instructions differ, and only because r5 and r6 are exchanged: retail has the address of `position` in r5
and the GOT base (later `&s_player`, later the hospital) in r6. The unit was not linked past this mismatch.

Cause, from the dumps:

- `> 0` adds the sign heuristic (73%) to the call heuristic (71%). The pick-up block gets 13.1%, frequency
  1161, so block reordering leaves it for a later round than with 29% (frequency 2565). This fixes the block order.
- The allocator gives r5 to the more frequently used of the two registers. The uses of the GOT base are all outside
  the pick-up block and weigh 48,840. `position` has nine uses inside it and weighs 45,940 at 1161.
- `position` comes first when the pick-up block's frequency is about 1,490 or more, a probability of
  at least 16.8%. The block order was only seen correct at 13.1%, and block reordering takes the block earlier from 20%.
  Retail's probability is therefore probably between 16.8% and 20%.
- 19.1% lies in that range. It is what GCC computes from the sign heuristic (27%) and the early return
  heuristic (39%), as for the timer test above. This suggests a sign test whose arm meets the early return
  heuristic and not the call heuristic. No form that does this was compiled, as no attempts are left.

## Block order (round 21, 6 of 6 attempts)

The block order simulator reproduces the order of attempt 6. It gives retail's order if the pick-up branch has a probability between
about 16.8 and 21.5 %. An inline member that contains the branch and is inlined late would give 20.7 %. The change is written out in
the round 21 proposal for `0x2e2fac` and was not compiled.

## Attempt 7 (worker r21-x3, 2026-12-24; attempts so far: 7)

The user approved one more form, the text of `rollout/r21/ask-1/0x2e2fac.md`: the pick-up arm in an inline member
`startPickUp`, called from an arm that returns at once. It was compiled once in unit `tu-ambulance-side-mission`:
`AmbulanceSideMissionPickUp-attempt7.patch`.

It misses: 340 bytes against 340.

- The exchange of r5 and r6 is gone: `&position` is in r5 and the other values are in r6, as in retail.
- The block order is wrong again. Retail has the delivered block at +0x74 and the pick-up block at +0x9a. Ours has
  the pick-up block at +0x74 and the delivered block at +0x122, with the branches at +0x58 and +0x64 to match.
- The frame is 72 bytes, as in retail, but the vector temporaries are in other slots. The copy for `enableCheckpoints` is
  at sp+48 in retail and sp+0 here. The pairs for `calculateTime` and `calculateMoney` are at sp+24, sp+36, sp+0 and sp+12
  in retail, and at sp+12, sp+24, sp+36 and sp+48 here.
- Inside the blocks the instructions agree otherwise. The 13 other functions of the unit were unchanged at object level.

So the arm weighs enough for the register, and too much for the block order.
