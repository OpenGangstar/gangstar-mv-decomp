# Path::addWaypoint (nonmatching)

- Symbol: `_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE`, retail 0x327298, 444 bytes.
  There is no WCH counterpart and no credit is claimed.
- Source: `PathAddWaypoint.patch`, which applies to `src/game/world/Path.cpp`. Compile unit
  `tu-path` with `-finline-limit=72` added; its 10 selected functions stay the same with
  that flag.
- Attempts: 6 of 6. Nothing further may be compiled without permission.

## Best result (attempt 6, object level)

The size is equal, 444 bytes. One block is placed differently. In the waypoint vector's growth
path retail has `beq` over `adds r2, r3, #0` (0x32737c). The compiled code branches to that
instruction at the end of the function and jumps back. All other instructions agree.

## What produced the match so far

1. `getDistanceFrom` computes three scalar differences instead of building a temporary vector.
   The constructor's return label otherwise hides the `sqrt` call from GCC's call heuristic,
   and the distance block is laid out inline instead of after the return.
2. The freed pointer is the end of the reverse destroy loop, as in Path's destructor.
3. The element copy uses a separate `current` pointer and a small construct helper. Without
   them one pointer increment moves to the loop latch.
4. The growth function is a member template defined outside the class without `inline`. It is
   then still a call when branch probabilities are estimated, so the call heuristic makes the
   growth path rarer, and it is inlined later from its IPA clone.

## Next hypothesis (not compiled)

Retail lays out the waypoint growth path as if it were more frequent than the float one. That
is what an early-inlined body gives (15% instead of 6.7%). Define the growth function inline
in the class for `vector3d` (the form of attempt 5) and keep it out of the class for `float`.

## Attempts

1. Reduced STLport model: 444 bytes, different block order and registers.
2. if/else spelling of the distance: no change.
3. Unit view, scalar distance, reverse destroy loop: 476 bytes.
4. No destroy loop for float, non-const copy pointers: 456 bytes.
5. Complete `_M_insert_overflow` body, defined in the class: 456 bytes, layout only.
6. The same body defined outside the class, with `-finline-limit=72`: 444 bytes, one block.
