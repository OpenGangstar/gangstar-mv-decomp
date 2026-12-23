# Static CCustomBatchGridSceneNode::CreateCollisions (0x2d094c, 1100 B)

The overload with nine arguments, which builds the body of one collision triangle or quad.
Status: matched by attempt 7, which the user allowed as an exception to the limit of 6.
The function is selected in unit `tu-batch-grid`; the candidate source is removed. This
note keeps the attempts and the findings.

| attempt | bytes that differ, relocations excluded | change |
|---|---|---|
| 1 | 155 | first form |
| 2 | 126 | shape type stored as int, not as a short enum |
| 3 | 75 | the static counter counts quads only |
| 4 | 551 | centre as b2Vec2, arms of the oneSided test swapped |
| 5 | 551 | extern template std::min: bytes identical to attempt 4 |
| 6 | 632 (one instruction, then shifted) | arms swapped back, `d != vector3d(0, 0, 0)` |
| 7 | 0 (1100 bytes, exact after linking) | first test on `d` stored in `const bool quad` |

## Why attempt 7 matches

GCC puts the older SSA name first. `d.X` is now read in the function itself and dominates
the sum, so it comes first. `d.Y` is only partially available there; PRE gives it a newer
name, so it comes second. The second test on `d` keeps the operator.

## Findings

- The test on `d` must be made through a merged 0/1 value. That gives the quad a
  probability of 50 percent, not 87.5, which fixed all stack slots and registers.
- IRA orders spill slots by the summed frequency of the pseudos that share a slot.
- A triangle is one-sided: with the flag set the heights are -999999 to max(z), else
  min(z) to 999999, and the winding is reversed.
