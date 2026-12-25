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
