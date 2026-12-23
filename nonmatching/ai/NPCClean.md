# NPC::clean (nonmatching)

- Symbol: `_ZN3NPC5cleanEv`, retail 0x326394, 144 bytes. The WCH body differs completely.
- Source: `NPCClean.patch`, which applies to `src/game/ai/NPC.cpp` (unit `tu-npc`).
- Attempts: 6 of 6 (five by an earlier worker, one here). Nothing further may be compiled
  without permission.

## Best result (attempt 6, object level)

The size is equal, 144 bytes, and the registers agree. One block is placed differently. After
the scene node flag test retail has `bpl` to the shared return and falls through into the
RemoveAndDestroy call. The compiled code has `bmi` to the call, with the return before it.

## Finding

The earlier forms cleared `weapon` unconditionally. Retail skips that store together with the
RemoveAndDestroy call (0x3263ee branches to 0x3263fe), so the store belongs inside the `if`.
This also explains the zero that retail keeps in r7 across both calls.

## Next hypothesis (not compiled)

Read the flag through an inline accessor returning `bool`, as the earlier best form did, or
nest the tests so that the call is not in the block directly after the flag test. GCC's call
heuristic then no longer makes the call path the unlikely one.
