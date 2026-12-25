# DP_Default::onKeyboardInput (0x371770, 2180 B)

## Update 2026-12-25: matched (r31-w8, three attempts in this visit)

`tu-debug-console` selects the function, and the linked bytes equal retail. The earlier count was unknown ("at least" six and four snippets).

The simulator gave retail's whole block order for the graph of the saved form with two changes: one switch edge slot in front of `'0'`
is freed, so that the last case (`'o'`) moves into it, and case `'J'` is slightly less frequent than the other cases.

1. **Form 1** (2180 bytes, 87 differing): an empty case with a value below `'0'`, and `if (player)` around the body of case `'J'`.
   GCC drops the edge of an empty case because it equals the default and moves the last edge into the gap. The test of `player` folds, since the
   function has returned already for a null pointer, but it runs through the profile pass and lowers the frequency by rounding. This gives all 30 blocks
   retail's order.
2. **Form 2** (79 differing): case `'E'` moved behind `'S'` in the source. This gives the r2/r3 rotation of the reloads of `released`.
3. **Form 3** (0 differing): the test of case `'A'` has a fourth term, `!isMovingLeftward`, which was set to false just before and folds.
   Without it the third test is the last one in front of a call and gets 29%; GCC then inverts the branch and adds a jump to the shared
   `move(0, 0)`. With it the third test leads to another test, gets 61% and keeps retail's `beq`/`b` pair.

Inferred, because retail shows only their effect: the empty case (its key value is unknown), `if (player)` in case `'J'`, and the fourth term in case `'A'`.
The source has a comment at each. The members' `.bss` flag `screenshotMode` is placed through `local_data`, and the function's statics are uncredited.

The older notes follow.

- Source: `DPDefaultKeyboard.cpp`, the whole `DebugConsole.cpp` translation unit with this member
  added. Build it as `src/game/core/DebugConsole.cpp` with the flags of unit `tu-debug-console`.
- Size: 2172/2180. Compared case by case, 28 of the 30 case bodies have the retail instructions and
  registers. The straight comparison reports 750 of 922 only because the case blocks are placed in a
  different order.
- Remaining differences:
  1. Case 'J' reads GetPosition three times. Retail gives each result its own stack slot
     (sp+0x64, 0x58, 0x4c); the object reuses one. This also shifts the slots of case '5' and the
     frame (0x84 in retail, 0x6c in the object). Named locals, discarded calls, unused `.X/.Y/.Z`
     reads and an unused `triangle3d` give the same bytes.
  2. Case block order (key characters):
     - retail `mo3405CDEFA6BGLMOPRQSTY` then `` `jkWUXJ ``;
     - object `o03564ABCDEGJFLUWXQRSTOP` then `` `MYkmj ``.
- Source order fixes the r2/r3 rotation of the reloads of `released`: the order in the source here
  gives every one of them. It does not affect block order.

## How GCC 4.4 orders equal case blocks

The order comes from the Fibonacci heap in bb-reorder.c. The dispatch block pushes its targets in
descending key order, all with the same frequency, and ties leave the heap in an order that depends
on how many successor blocks each processed case pushes. A simulation of libiberty's heap with the
natural successor counts reproduces the object's order exactly (30 of 30). To get retail's order from
the same list, 'm' needs a slightly higher block frequency and 'J' a slightly lower one, so the
unknown is something that changes those two frequencies, probably the shape of case 'J' above.

## Attempt count of onKeyboardInput

The notes, the ledger and the git history do not give a number. They name the variants above, some of them only as
"the same bytes". At least five forms were compiled. Treat the function as at the limit of six.

## Diagnosis r21-d5 (saved form recompiled unchanged)

**Case 'J'.** The `vector3d` of this source has no user-defined copy constructor. GCC then drops the unused results of the three
GetPosition calls, and they share one slot. With a user-defined copy constructor, as other units declare it,
each result keeps its own slot. That accounts for the 24 bytes of frame (0x84 against 0x6c). Confidence medium.

**Block order.** Not solved. In the simulator one unit more for 'm' and one less for 'J' does not give retail's order with the
control flow graph of the saved form. No change of one or two case frequencies by one unit does; the best agree in part.

**Attempts.** The ledger list says 2, the section above says at least five and to treat it as the limit. The number is
unknown, so nothing was compiled for the function itself. Four small functions that build a pair from two
calls repeat part of case 'J' and are counted as 4 further attempts.

Free recheck 2026-12-25 (not counted): `DPDefaultKeyboard.cpp` in today's `tu-debug-console`: 2172/2180, 1618 differing bytes.

## Round 29 (r29-w8): one attempt

The saved source now has a user-defined copy constructor in `vector3d`. This confirms the diagnosis of r21-d5: the three GetPosition results of
case 'J' keep their own stack slots, and the frame is 132 bytes as in retail (it was 108). The size stays 2172 of 2180, because only the
order of the case blocks differs now.

Retail's order from the jump table is ``mo3405CDEFA6BGLMOPRQSTY`jkWUXJ``; the object gives ``o03564ABCDEGJFLUWXQRSTOP`MYkmj``. The first section has
'P' and 'R' right but 'k' and 'j' the wrong way round.

Simulator results (the simulator reproduces the order of the object's 30 case blocks):

- With a frequency of 291 instead of 290 for 'm' and one more entry pushed by the dispatch block, the order becomes
  ``mo04356ABCDEFGJLMOPRQSTY`jkWUX``. The whole end of retail's list then agrees.
- With 289 for 'J' in addition, and one or two more successors for '5' and 'm', 'J' moves to the end:
  ``mo03456ABGLMOPRQSTY`jkWUXCDEFJ``. That leaves 8 of 29 neighbours wrong.
- Single changes and pairs of changes by one unit give nothing better, so the cause is not only a rounding difference.

No source form follows from this yet, so no further form was compiled. Next step: explain why 'm' is more frequent than the other cases, and look
for a block that the dispatch block pushes in addition to the 30 cases and the default.
The static initializer 0x3727c8 stays blocked by this function and by the empty clone call.
