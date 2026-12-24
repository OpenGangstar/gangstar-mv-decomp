# Trail::Update(left, right, force) (0x2e2354, 218 B), nonmatching

Source: `TrailVectorUpdate.cpp`, unit `tu-trail`. 6 attempts (limit reached). 218 of 218 bytes; only the order of two
blocks differs. Retail places the three `AddPoint` calls before the `points[0]` block.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

In the saved form the `unknown68` branch gets 20.7 percent and its block frequency 1427, below the 2172 of the
`points[0]` block. The simulator in `rollout/bbro-sim` gives retail's order for 32 to 50 percent. A separate
`AddPoint(left, right, false); return true;` after that test is expected to give 39 percent. Proposal 0x2e2354.

The 39 percent was read from a snippet that follows the statements of this function too closely for the rules of round
21. The user has to decide whether it counts as an attempt.
