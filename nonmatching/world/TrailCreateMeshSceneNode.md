# Trail::CreateMeshSceneNode (0x2e2538, 1168 B), nonmatching

Source: `TrailCreateMeshSceneNode.cpp`, a whole copy of the Trail.cpp unit with the
candidate added (attempt 5). Unit `tu-trail`. Ours is 1160 bytes, 525 against 531
instructions. 26 bytes differ outside relocations. The only code difference is one
duplicated tail in the cold part of the function; the rest of the count is the padding
and literals that move with it.

At 0x2e2998 retail clears the map state, reloads `indices.buffer`, and then carries its
own copy of the block "clear the pointer, test the old one" before it branches back. Ours
branches to the shared block instead.

The unit needs a stand-in for the retail local clone
`CVertexStreams::setStream(...).clone.2` (0x2e1e50, 58 bytes and 2 of padding).
`setStreamUnforced` in this source has the same instructions as retail in the object
listing. It has not been verified by a linked comparison.

## Attempts (6 of 6)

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

## Findings

- bbro duplicates the tail only when it forms a trace of one block. The tail has
  frequency 648 and the edge to the `drop` call 508, above the round 1 threshold of 450,
  so our trace goes on. The tail must stay at or above 450 with that edge below it.
- The predicted fix is a call in the `if (buffer)` body when the profile is made. The
  outer test then falls from 72% to about 62%, which gives about 560 and 439.

## Next form

Attempt 6 with `__attribute__((noinline))` on `~SMapBufferWrite`. The helper then has two
callers, so it is expected to stay a call until after the profile pass.

A separate tryunit run linked that destructor (0x2e1e8c, 68 bytes) exactly with the
attribute, with the unit otherwise unchanged. It cannot be selected: `check_repository`
refuses it because it is not a game function in `config/tu.tsv`. It has to be an uncredited
definition of the unit.
