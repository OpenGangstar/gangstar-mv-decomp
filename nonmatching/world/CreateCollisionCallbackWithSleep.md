# CreateCollisionCallbackWithSleep (0x2d65f4, 112 B), nonmatching

Source: [CreateCollisionCallbackWithSleep.cpp](CreateCollisionCallbackWithSleep.cpp), built with
`-fno-data-sections`.

The instructions match retail (112 of 112 bytes, 6 differ), except that the function's own
counter is addressed at anchor+0 instead of anchor+20. In retail, the block at 0xaa54ec starts
with `CreateCollisions::count`, `CreateCollisionsList::countcol` and `vHalf`. GCC places the
counter when it expands the function, before any unreferenced placeholder. The offset can only
be right when CreateCollisions (0x2d2904) and CreateCollisionsList (0x2d161c) are compiled in the
same unit before it. Both are unmatched.

## Attempt count: 4 (limit 6)

Worker misc-2 recorded the plain form, `__builtin_expect(..., 0)` on both conditions, used
placeholders for the three objects, and `-fno-toplevel-reorder`. The last one gives the right
order but switches section anchors off.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

Only the offset of the counter differs (+0 against +20). It depends on CreateCollisions and CreateCollisionsList
being compiled earlier in the unit, because their static counters come first. This function needs no change of its
own and follows those two.

Free recheck 2026-12-25 (not counted): `nonmatching/world/CreateCollisionCallbackWithSleep.cpp` in today's `tu-batch-grid`: 112/112, 6 differing bytes.
