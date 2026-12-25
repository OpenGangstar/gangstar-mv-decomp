# BehaviorManager::load (0x2c97f8, 404 B): nonmatching (register allocation)

Source: [BehaviorManagerLoad.cpp](BehaviorManagerLoad.cpp), a drop-in for
`src/game/ai/BehaviorManager.cpp`, compiled with the unit's flags.

Result: 396 of 404 bytes. Control flow, calls, constants and strings match.
Retail keeps the GOT base in r8 (adding `mov r2, r8` copies) and uses r7 for the
allocation result, the cached `behaviors` pointer and the name. GCC here gives
the GOT base r7 and the others r8.

Attempts: 6 (limit reached). misc-2 tried five forms: the base form, no name
local, `count != 0`, a count local and `count << 2`. r5-mgr tried this form,
which reads `behaviors[i]->name` directly with no locals, both with and without
`-fno-ivopts`. None moved the GOT base to r8.

If it is matched later, the unit's strings can become plain literals: retail
0x5ba800-0x5ba8db is one pool in source order, except "Player", which retail
pooled at 0x5b7d1c.

## Diagnosis, round 21 (2026-12-24, r21-d8): measured only

In the allocator dump the GOT base (r156) has cost 13924 inside the first loop, more than the behaviour name (r147, 8324) and the
`behaviors` pointer (r148, 8412), so it gets the low register. Retail needs the opposite. No source cause was found.

## Round 29 (r29-w2): rebuilt with dumps, no new form compiled (total still 6)

396 / 404, 273 differing bytes. The block order is already retail's; only the allocation differs (GOT base r7 instead of r8). The references to the GOT base in the
loop weigh 7094 (address of "Player") plus 6873 (the five stores, at 50% each), against 13745 for the uses of the name, which are cheap moves. The base would
lose r7 only if each store had less than about 25%, but then the block order would change, because retail has the second store inline after its
test, which needs 50%. So the cause is not in the branch probabilities. Nothing else was found.

## Round 31 (r31-w4): reading only, no new form compiled (total still 6)

The joined-condition helpers that matched other functions this round do not apply. Exactly one of the five stores runs for a known name, so their
weights add up to nearly the loop frequency however the tests are predicted. The weight of the GOT base therefore hardly changes with the branch
probabilities, and retail's block order still needs about 50% on the first two tests. The cause must lie in the weight of the name or in the way
the allocator orders the two, and no source form for that was found.

## Round 32 (r32-w8, 2026-12-25): form 7, 7 attempts in total

The saved form was rebuilt without a change: 396/404 bytes, 273 differing bytes. Form 7 uses the plain literal `"Player"` in place of the
named array: 396/404, 273, the same result. The saved source is unchanged.

The allocator dump corrects the earlier diagnosis. Pseudo register r156 is `this`; the GOT base is r158.

| Value | Spill cost | Priority |
|---|---|---|
| GOT base (r158) | 22368 | 2485 |
| index (r150) | 17016 | 1890 |
| name (r147) | 16648 | 1664 |
| behaviors pointer (r135) | 11952 | 1086 |

The GOT base is coloured before the name and takes r7. Of its cost, 11216 comes from outside the loop and 11152 from inside. Retail
colours the name first. One of these would explain it:

- the loop weighs at least about 2.05 times more against the entry (a loop estimate of 95.5% or more, now 91%);
- the later name tests weigh more: the sum of their weights minus that of the stores must be about 2.0 (now 0.97);
- one more value is live in the loop. The register pressure is 13, exactly the limit. At 14 GCC would colour the loop as its own region,
  where the base costs 11152 and the name 16648.

No natural source form for any of the three was found. The next step is to look for one, not to reorder declarations.
