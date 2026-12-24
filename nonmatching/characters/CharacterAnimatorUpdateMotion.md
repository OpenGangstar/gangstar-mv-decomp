# CharacterAnimator::updateMotion(bool, bool, int) (0x334c20, 248 B) - nonmatching

Source: `CharacterAnimatorUpdateMotion.cpp`, on the class view of
`src/game/characters/CharacterAnimator.cpp` (unit `tu-character-animator`).
Size 248/248. Every block has the retail instructions; only one block is in
another place. Retail lays the switch out as case 7, the join, then cases 6,
1, 2, 3, 4, 5. Ours is case 7, the join, then 1, 2, 3, 4, 5, 6.

Attempts (6, limit reached):

1. `motion = vector3d(px - lx, py - ly, 0)`, cases 1 to 7 in order: the X
   difference is computed first and case 1 comes before the join (240 B).
2. `delta = position - lastPosition; delta.Z = 0; motion = delta`, case 7
   first: the kept arithmetic, block order as above.
3. Cases 7, 6, 1 to 5: same bytes as 2.
4. Case 7 falling through into 6: 244 B, case 5 follows the join.
5. A leading `default: break;`: same bytes as 2.
6. Cases 7 down to 1: same bytes as 2.

## Diagnosis, round 21 (2026-12-24, r21-d8): explained

The block order follows from the order of the switch's outgoing edges. An explicit empty `case 0: break;` puts the edge of case 7 before that of case 1,
because GCC removes the redundant edge of case 0 by moving the last edge into its place. The simulator then gives retail's order exactly, and
an unrelated switch showed the same effect. The complete text is in the round's proposal file `rollout/r21/proposals/0x334c20.md`. No changed form was compiled; the attempt count is unchanged.

## Round 21: the approved extra attempt (attempts so far: 7)

The user approved one compile of the saved form with one added line, `case 0: break;` before `case 7`.
Patch against the unit's source: `CharacterAnimatorUpdateMotion-7.patch`.

Compiled inside `tu-character-animator` with the unit's flags: 248 of 248 bytes, 50 bytes differ outside relocated
fields. The other 14 functions of the unit keep their bytes. Every block again has the retail instructions, and
only the order differs, but it is a new order:

- Retail: case 7, the join, then 6, 1, 2, 3, 4, 5.
- Attempt 7: case 1, the join, then 6, 7, 2, 3, 4, 5.
- Saved form: case 7, the join, then 1, 2, 3, 4, 5, 6.

The empty case moves case 6 directly behind the join, as in retail, but it also exchanges cases 7 and 1. The
prediction (only the edge of case 7 moves to the front) was therefore wrong.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: 7. Both saved forms were rebuilt unchanged. The round 21 prediction about the edges of the switch was right, but the
predecessors of the join also matter: they are in source order, and removing the empty `case 0` moves the last body of the source to the
front, which is then placed before the join. Attempt 7 had case 1 last. With the cases in ascending order case 7 is last, and
the simulator gives retail's order exactly. Proposed (high). Not compiled.
