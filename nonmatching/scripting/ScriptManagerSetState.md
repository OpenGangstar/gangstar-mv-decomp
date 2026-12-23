# ScriptManager::setState (0x307c60, 676 B): nonmatching

Source: `ScriptManagerSetState.cpp`, an excerpt for `src/game/scripting/ScriptManager.cpp`
(unit `tu-script-manager` flags). The object is 676 B, as in retail, and every block has the
retail instructions. Two differences remain:

- Block order. Retail places case 4/1, case 0, case 3/6. GCC places case 4/1, case 3/6, case 0,
  so the shared `getInstance()->showTutorial()` tail stays in case 3/6 instead of case 0.
- In case 4/1, r9 and r10 are swapped: retail keeps the HUD pointer in r9 and the
  `Player::s_player` GOT offset in r10.

Nine forms were measured, all 676 B with the same order: five case orders in the source, an
`if` around the whole body, no `default`, explicit empty cases 2 and 5, and reading the HUD
pointer without a local in case 0. The case order in the source has no effect.
The two differences probably share one cause, the estimated block frequencies.

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged inside the real unit, no new form compiled)

The block order is a pure tie. In `193r.bbro` the first blocks of case 0 and of case 3/6 both have frequency 450 and the same
priority, because the block with the table jump ends a trace and all five edges have 20%. The heap then decides by the order in which the edges
leave the table jump. The block-order simulator reproduces our real order exactly. For all 120 edge orders it gives only two results:
ours when the edge of case 0 comes before the edge of case 3/6, and exactly retail's order for all 26 blocks when it comes after.
GCC makes these edges in order of the case values (default, 0, 1, 3, 4), so the order of the cases in the source has no effect, as
the nine forms showed.

So in retail something changed the edge list, or gave case 0 a slightly higher frequency. Fifteen snippet shapes with other types
(empty cases, empty inline calls, dead stores before a fall-through, separate bodies for 3 and 6, a `goto` to a common tail,
`return` in a case, `do while (0)`, an enclosing `if`, an extra test in case 0) all kept case 0 first.
No source form was found. The r9/r10 exchange in case 4/1 is not explained by the tie. Attempts: 9, unchanged.
