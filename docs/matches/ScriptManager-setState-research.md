# ScriptManager::setState (0x307c60, 676 B): research record

Update 2026-12-25: matched in `src/game/scripting/ScriptManager.cpp` (round 30, attempt 12 in total; 13 is the same form with another
argument type, and that one is in the source).

The last difference was the order of case 0 and case 3/6, a tie that GCC breaks by the order of the edges that leave the table jump. The form
proposed in round 29 gives retail's order. It has three parts:

- the default label stands first and has a statement of its own that disappears after inlining;
- cases 2 and 5 have an explicit `break`, so the edge to the end of the switch exists without the default edge;
- case 3 has a statement that disappears too, and falls through to case 6.

The first control-flow cleanup removes the empty default block. Its edge is a duplicate then, and GCC fills the gap in the edge list with
the last edge, the one of case 6. Case 3 is merged with it afterwards, so case 3/6 stands before case 0.

What is proved and what is not: the bytes are exact with this form, and without the two vanishing statements they were not in any of the
earlier forms. What the statements were is not known. The source writes them as `traceState(state)`, an empty inline function, which stands
for a debug trace that the release build drops. The name, the argument and the kind of statement are inferred.

The jump table (28 bytes) is at 0x5bc84c, directly in front of the unit's transition tables.

# Earlier notes (the source file they name was removed)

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

## Round 29 (2026-12-25): 2 more attempts, 11 in total, better form saved, parked

| Form | Result |
| --- | --- |
| `s_hudManager` declared as a constant pointer and used directly, without a local | 676 bytes; the exchange of r9 and r10 in case 4/1 is gone, only the block order is left. Saved in `ScriptManagerSetState.cpp` |
| The same with `case 2: case 5: break;` and an empty inline call between the labels of case 3 and case 6 | same bytes |

So the two differences did not share one cause. The 86 other functions of the unit stay exact with the constant pointer.

For the order of the edges: GCC makes them in the order default, 0, 1, 2, 3, ... and a removed edge is replaced by the last one of the list.
Cases with only `break` get the label after the switch before any edge exists, so they never cause a removal (second form). Case 3/6 comes
before case 0 only if the default edge is removed while the edge of case 3/6 is the last one. That needs a default part with a statement that
vanishes after inlining and an own block for case 6 or 3 that also vanishes, with the default part standing before them in the
source. Nothing in the binary shows such statements, so this was not compiled. An empty inline trace or assert call would be the likeliest
source of them.
