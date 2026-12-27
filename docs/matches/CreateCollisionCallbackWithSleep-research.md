# CreateCollisionCallbackWithSleep (0x2d65f4, 112 B)

## Update 2026-12-25: matched (r34-w1, attempts 5 and 6, 6 in total)

`CreateCollisionCallbackWithSleep` (0x2d65f4, 112 bytes) is exact in unit `tu-batch-grid`. The source is `src/game/rendering/CCustomBatchGridSceneNode.cpp`. The unit uses `-fno-data-sections`; the
evidence is in `UpdateBillboards-research.md`.

The six bytes that differed were only the offset of `count` from the section anchor (20 in retail). They were not a call to CreateCollisionsList, which this function does not
call.

| Attempt | Form | Result |
|---|---|---|
| 5 | in the merged unit, defined at its retail place behind the other callbacks | 112 bytes, 6 differ: `count` comes before `vHalf` in `.bss` |
| 6 | defined before `CreateCollisionCallback` | exact |

Cause: GCC gives a local static its place in `.bss` when it expands the function. It expands in the postorder of the call graph, which starts with the newest node, and the
inline copies made by the inliner are the newest nodes. `queue::push` goes into both callbacks with equal priority. The callback defined later is served last and
takes over the original node; the other one gets a fresh copy and is expanded after the static initializer. In retail the `count` stands behind `vHalf`, which only the
initializer uses, so this function was expanded last. The definition before `CreateCollisionCallback` is inferred from that; the addresses of the functions in retail are in the other
order.

`countcol` of CreateCollisionsList also has to be in `.bss`. That function stood in the unit as an open extra without credit then. It is matched since 2026-12-27.

The rest of this file is the research history; statements there that the function does not match are out of date. The candidate
source named there has been removed.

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

## Round 34 (r34-w1, 2026-12-25): nothing compiled, 4 in total

CreateCollisions (0x2d2904) is matched in today's unit. CreateCollisionsList does not have to match first. Its attempt 19 has exactly retail's size (4840 bytes, compiled as a copy of the unit with `-fno-data-sections`), and
`BatchGridCreateCollisionsList-form19.patch` turns the saved source into it. An uncredited function of retail's size may stand in the unit as an open extra (docs/BUILDING.md, "Open extras").
With `countcol` in its place the counter should get its offset of 20.
