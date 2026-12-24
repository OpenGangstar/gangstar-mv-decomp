# TrailMgr::AllocTrail (`_ZN8TrailMgr10AllocTrailEv`, 0x2e2ac4, 70 B)

## Update 2026-12-25: matched (attempt 9, r29-w6)

`src/game/world/TrailMgr.cpp`, unit `tu-trail-mgr`, 70 bytes at 0x2e2ac4. Round 29 used three attempts:

1. The dead test as an inline function with two returns (`if (life > 0) return false; return true;`), joined to the slot test with `&&`: 68 bytes.
   The inline function removes the null-return prediction from the inner tests, but the slot test drops to 50 percent and the loop step stays after the
   dead test.
2. The same with nested `if` statements instead of `&&`: 70 bytes, 2 bytes different. The block order is retail's. Only the operands of the loop
   compare were exchanged.
3. The trail count in a local before the loop: exact.

No compiler flag and no `__builtin_expect` is needed. The `-fno-reorder-blocks` setting of the earlier probes is not supported by this match.

The history of the first six attempts stays in `nonmatching/world/TrailMgrAllocTrail.md`, and the old candidate in
`nonmatching/world/TrailMgrAllocTrail.cpp`, because `docs/matches/cross-game-functions.json` refers to both.
