# NPC::onEvent (0x325d5c, 320 bytes): nonmatching

Source: `src/game/ai/NPC.cpp`, where the function is an uncredited open extra of `tu-npc`. Its thunk
`_ZThn976_N3NPC7onEventEPK6IEventPK12EventManager` (0x325d48, 20 bytes) is exact and selected.

The function has retail's size. One branch differs, after the out-of-line `isInAVehicle` call:

- retail: `bne` to the `getEventID` block, then `b` to the return;
- here: `beq` to the return, then `b` to the `getEventID` block.

The inline `isVisible()` accessor puts the `isInAVehicle` block out of line. Without it 22 lines differ.

Worker misc-2 made 30 attempts, so the limit is long passed. No effect on the branch: `!a && !b`, nested ifs,
`goto`, a bool local, an inline `canReact()`, ternary and `if` forms of `isVisible`, and `__builtin_expect` on each
operand and on the whole condition. Round 17 only moved the saved form onto the class view of NPC.cpp.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Remaining difference: `bne getEventID; b return` in retail, `beq return; b getEventID` here, after `isInAVehicle`.

The test has exactly 50% (no predictor), so GCC keeps the direction it got at expansion. The block order is already
right. The simulation leaves two ways to retail's bytes: the same 50% with the opposite direction at expansion, or
less than 50% on the return edge together with a much colder `isInAVehicle` block (at most about 1600 for 39%; it is
3507 now). The second does not fit `isVisible()`, whose flag test has 50%.

No proposal.

## Round 29 (r29-w8, no new attempt)

The simulator was run over combinations of the first five probabilities. With an early-return prediction on the edge from `isInAVehicle` to the
return, the block order stays right, but the `getEventID` block (12 bytes) is copied behind `isInAVehicle`. The copy is not made only when the
frequency of the `isInAVehicle` block times the probability of going on is below 1000 of 10000. With 61% this means a frequency below 1640; it is 3507 here, and
1689 is the lowest that the ordinary predictions of a direct form give in retail's order. So the second way of round 19 needs still
another predictor in the visibility test. No form was found that gives it.
