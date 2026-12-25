# SpawnZone::HasFreeSlot const (0x32cb28, 396 B)

## Update 2026-12-25: matched (r30-w5, attempt 13, the first in round 30)

EXACT in `tu-spawn-point` (396 bytes). Form 13 is form 7 (separate zone kind tests, one result variable, plain `if (kind == 16)` first,
`maxCount > current` in that arm) with an object of the whole function that has an empty destructor (`FunctionScope`).

This is the form asked for below: the kind 16 arm no longer leads straight to the return block when branches are predicted, because the
inlined destructor leaves a label there. The early return heuristic does not apply, the test keeps 48.8 %, and block order and registers
are retail's. `NPC::debug` needed the same object for the same reason.

What is proved is only that something without code separates the last statement from the return. That it was an object with an empty
destructor, for example a profiling scope that does nothing in this build, is an inference, and the name is invented.

The text below is the history before the match. The saved patch it names was removed.

The first candidate (removed, see round 29 below) compiled to 404 B against
retail's 396 B, with `non_reloc_diff=303`. The logic is fully decoded:

1. The metatype constants come from `s_metatypesSpawnCst[+0x2c]`. The
   GOM type counts [3], [17], [16] and [8] are loaded up front.
2. The zone limit is the night limit (+0x8c) when
   `DayTime::s_dayTime.period == 3`, otherwise +0x88. A negative limit
   falls back to the metatype default.
3. Zone kinds 3, 17 and 8 default to 4 and are capped by `gPhonePerf`
   +0x1c, +0x24 and +0x20 respectively.
4. Type 16 compares directly. Otherwise the code counts list-0 objects
   with `s_type == 8`, the `flags & 0x400` mask, and `vf 0x10c() != 0`.
5. It returns `current < max && sum - counted < 8`.

Two retail forms are reproduced:

- The non-folded `ands/cmp` mask test, through an inline
  `hasFlags(mask)`.
- The non-bool virtual return, `subs/sbcs`, by declaring it `int`.

Block placement and register allocation do not match:

- In retail, the kind-3 test and the night test are out of line (cold),
  and kind 8 falls through inline while kind 17 goes after the
  epilogue.
- `__builtin_expect` on kind 3 and on the night test gives the cold
  placement, but GCC moves kind 8 out of line as well.
- Retail keeps `current` in fp and spills `counted`; the candidate does
  the reverse.

Variants tried: a switch (it compares 8 first), an if-chain, an expect
on 3, and an expect on 3 and 17.

## Round 21 (r21-d23)

The saved form was recompiled unchanged with the flags of `tu-spawn-point`: 404 of 396 bytes, as recorded. No changed form was
compiled. The comparison confirms the block order described above; its cause was not found, and there is no proposal.
Attempts used: 6 of 6.

Free recheck 2026-12-25 (not counted): `SpawnZoneHasFreeSlot.cpp` in today's `SpawnPoint.cpp`: 404/396, 303 differing bytes.

## Round 29 (r29-w7): size and block order exact, 86 bytes differ

The best form is now `SpawnZoneHasFreeSlot.patch`, a patch for `src/game/world/SpawnPoint.cpp`. It gives 396 of 396 bytes, every block in retail's order,
and 86 differing bytes that are only register choices. The old standalone draft is removed.

Confirmed causes:

- The three zone kind tests are separate `if` statements, not an `else if` chain. Each gets 28 % before jump threading; afterwards the
  second has 28/72 = 39 % and the third 28/44 = 64 %. That alone gives retail's placement of the three arms and of the night limit without
  any `__builtin_expect`.
- The two kinds of return share their conversion to bool (`lsls; lsrs`) only when the kind 16 arm stands first in the source and the result is one bool
  variable. With that arm last (forms 8 and 9) the size is 400.
- With the arm first, the simulator gives retail's order when the kind 16 test has 48 % or more.
- The registers follow the weight of the counting loop. They are all retail's in forms 8 and 9, where the test has 48.8 % (28 % for the constant,
  71 % for the call in the other arm). At 61 % (form 11) r5/r7, r5/r6 and r9/sl are exchanged.

So retail has the kind 16 arm first and about 49 %: the constant and call heuristics without the early return heuristic. GCC applies that one
to an arm whose only successor is the return block.

| Form | Change | Result |
|---|---|---|
| 7 | separate zone tests, result variable, kind 16 first | 396, 261 bytes; test 37.8 % |
| 8 | `if (kind != 16) { ... return ...; } return current < maxCount;` | 400, 238; 48.8 %, registers of retail |
| 9 | as 7 with the arms exchanged, `maxCount > current` | 400, 238; 48.8 % |
| 10 | `switch (kind) { case 16: ... default: ... }` | 396, 215; the probability is lost at expansion |
| 11 | as 7, `maxCount > current`, the kind test in a bool with a second use | 396, **86**; 61 % |
| 12 | as 7, the kind 16 result through a small class with an inline constructor | 396, 261; the arm is not split |

What to try next: a form in which the kind 16 arm comes first and does not lead straight to the return block (two blocks at the time of the
prediction, or a statement after both arms are merged). The kind 16 comparison is written `maxCount > current`, the other one `current >= maxCount`.

Attempts: 6 in round 29, 12 in total.
