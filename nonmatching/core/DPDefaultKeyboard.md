# DP_Default::onKeyboardInput (0x371770, 2180 B): near match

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
