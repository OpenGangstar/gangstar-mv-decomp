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
