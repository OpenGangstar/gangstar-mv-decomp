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
