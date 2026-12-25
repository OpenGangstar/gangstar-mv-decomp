# NPC::onEvent (0x325d5c, 320 bytes): nonmatching

## Update 2026-12-25: matched (r30-w5, 3 attempts in this visit)

EXACT in `tu-npc` (320 bytes); the function is now a selection instead of an open extra. The 30 forms of misc-2 are listed below.

The source has two parts that belong together:

- `if (!isVisible()) { if (!isInAVehicle()) return; }`: nested tests, so no temporary is made for a joined condition, and the
  early return gives the exit after `isInAVehicle` 39%. A conditional jump with neither target next is inverted below 50%, which
  gives retail's `bne getEventID; b return`.
- `isVisible()` with three returns: `if (!sceneNode) return false; if (sceneNode->flags & 1) return true; return false;`. The
  block that joins its results is threaded completely. The block that tests `isInAVehicle` then keeps the frequency of the first
  predecessor, the null test (915), where `sceneNode && (sceneNode->flags & 1)` gives the sum (3507). At 915 the edge to the
  `getEventID` block is below the limit for copying a block, so no copy is made. This is the "much colder" block that the
  round 19 note asked for.

Forms compiled in this visit:

1. One helper with three returns for the whole condition: 332 B. The branch is right, but the `getEventID` block is copied.
2. Nested tests, `isVisible()` with `if (!(flags & 1)) return false; return true;`: 316 B. Both edges of the flag test have 50%,
   and the first one listed decides which block follows. Here that is `isInAVehicle`.
3. Nested tests with the flag test the other way round: exact.

The text below is the history before the match.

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
