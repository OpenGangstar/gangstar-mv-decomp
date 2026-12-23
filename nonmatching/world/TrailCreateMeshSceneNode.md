# Trail::CreateMeshSceneNode (0x2e2538, 1168 B), matched

Matched in `src/game/world/Trail.cpp` (unit `tu-trail`) at attempt 7: the limit of 6 plus
one attempt the user allowed. The notes below record how the match was reached.

The unit declares two uncredited functions: `~SMapBufferWrite` (0x2e1e8c, 68 bytes) as an
declared foreign COMDAT, and `setStreamUnforced`, a verified local extra for the retail local clone
of `CVertexStreams::setStream` (0x2e1e50, 58 bytes and 2 of padding).

## Attempts

1. First form: 1148 bytes. Wrong flag test in `commit`, scale (0, 0, 0), a second
   reference count on the index buffer, `first += 2` in the index loop.
2. `!flag3 || flag1`, scale (1, 1, 1), primitive fields assigned one by one, loop values
   from `i` as in the West Coast Hustle source: 1156 bytes, 81 differ.
3. `following` declared before `right`, and the buffer pointer cleared by swapping with an
   empty pointer: 1160 bytes, 65 differ. Two block placement differences are left.
4. `if (buffer)` through a plain `operator bool`: bytes identical to attempt 3.
5. `if (buffer)` through Boost's member-pointer conversion: 26 differ. The cold blocks are
   now in retail's order.
6. `~SMapBufferWrite` defined in the unit, with an `unmap()` helper shared with `reset()`:
   worse, because GCC inlined the destructor at every use.
7. Attempt 6 with `__attribute__((noinline))` on `~SMapBufferWrite`: exact.

## Findings

- bbro duplicates the tail only when it forms a trace of one block. The tail has
  frequency 648 and the edge to the `drop` call 508, above the round 1 threshold of 450,
  so our trace goes on. The tail must stay at or above 450 with that edge below it.
- The fix is a call in the `if (buffer)` body when the profile is made. `unmap()` has two
  callers, `reset()` and the destructor, so it stays a call until after the profile pass.
  The outer test then falls from 72% to 62.2%, the tail forms a trace of its own, and bbro
  duplicates it.
