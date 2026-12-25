# MenuManager::_zoomMap

Update 2026-12-25: matched in `tu-menu-manager-map`, 0x358030, 928 bytes, round 34, 1 attempt in that visit (8 in total).

| Form | Change to attempt 6 | Size | Differing bytes |
|---|---|---:|---:|
| 8 | `viewY` and `viewX` are declared directly after `extraX` and `extraY`, before the texture size is read | 928 | 0 |

The window width has two uses in the trees (`width / 2` for the view centre and again for the new left edge), so it is loaded at the statement that names it.
The rest of the view centre has one use and is expanded later, where the ratio needs it. With the early statement the width is alive together with `texture` and
`oldZoom`, which adds two conflicts in the allocator: its priority falls from 14776/9 = 1641 to about 14776/11 = 1343, below the 1383 of the new left edge.
The left edge then gets r6 and the width r7. The second scheduling pass moves the load back down to its old place, so the final code shows nothing of the
early load. The notes below looked only at the cost of the width and the left edge, not at the number of conflicts.

## Earlier notes (attempts 1 to 7)

The source of attempt 6 is in the Git history as `nonmatching/ui/MenuManagerZoomMap.cpp`.

Source: `MenuManagerZoomMap.cpp`, the last of 6 forms.
It was compiled inside the unit `tu-menu-manager-map`
(`src/game/ui/MenuManager_Map.cpp`, standard Thumb flags) between
`getMapMode` and `_drawMap`'s address.

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE` | 0x358030 | 928 | 928 B; `non_reloc_diff` 23; only r6 and r7 are exchanged |

## Remaining difference

Every instruction, call, stack slot and block agrees except for one exchange
in the block that rescales the window. Retail keeps the window width in r7 and
the texture height, the halved width and the new left edge in r6. GCC assigns
them the other way round. The two stores in the left clamp (+12, then +20 in
retail) swap order as a consequence.

The IRA dump explains the exchange. The new left edge (spill priority 1383)
is pushed before the width, so the width is popped first and takes r6. The
height and the new top edge use the same source shape and already agree.

## Facts recovered

- `Application::GetInstance` is called before the two scale factors are
  zeroed.
- Both view centres are named integers declared before the two ratios. That
  order puts the width load ahead of the first division.
- The ratios are named, so `mapHeight * ratioY` keeps its operand order.
- The clamps write the scaled size through the integer
  (`scaledWidth + (scaleX - 1.0f) * 480.0f`). With the float local, `fold`
  exchanges the operands of the addition.
- Naming the extra size inside the clamps makes GCC evaluate the limit before
  it converts the right edge, which is wrong.

## Attempts (6 of 6)

| # | Form | Size | non_reloc_diff |
| --- | --- | --- | --- |
| 1 | West Coast Hustle form plus scale factors | 920 | 370 |
| 2 | `GetInstance` first, named float map sizes | 920 | 354 |
| 3 | Reused `x`/`y` floats for the ratios | 924 | 283 |
| 4 | Named view centres, then named ratios | 928 | 31 |
| 5 | Form 4 with the extra size named inside the clamps | 916 | 166 |
| 6 | Form 4 with integer clamps; the right test recomputes the scaled width | 928 | 23 |

## Next hypothesis

Lower the spill priority of the width below that of the new left edge. The
width would need one reference fewer in the main block, for example through a
second pseudo for `right = left + width`.

## Diagnosis, round 21 (2026-12-24, r21-d8): cause known, no source form

The exchange of r6 and r7 is decided by the allocation order of two values: the width (cost 14776, priority about 1641) and the left edge
(cost 12448, priority 1383). The width is taken first and gets r6. Retail needs the width below the left edge. That would happen if the
width were two values, for example one that is local to the block with `width / 2`. The exchanged stores at +0x31e follow from the same
exchange. No natural source form was found. Nothing changed was compiled.

Free recheck 2026-12-25 (not counted): MenuManagerZoomMap.cpp in today's tu-menu-manager-map: 928/928, 23 differing bytes.

## Round 29 (r29-w5): attempt 7, parked

Attempt 7: `const int viewWidth = width;` after the new left edge is stored, used for `right` and in both clamps. Same bytes as attempt 6 (23
different). The variable is a separate value in the trees, but cse1 makes it a copy of the first load and drops it. CSE would keep the new
register only if it were still live after the last block of the path (8, 9, 11, 12), and the width is last used in blocks 10 and 12.

Numbers from the IRA dump, for the next try. One reference in the main block costs 3112. The left edge has four (12448); the width has four plus
2328 for the clamps (14776). Both have nine conflicts left when they are pushed. Retail's order needs one of these:

- the width as two registers, where the first one lives only in the main block. It then also gets a memory equivalence, which lowers its cost further;
- a fifth reference to the left edge that leaves no instruction behind.

Attempts so far: 7.

## Round 30 (r30-w6), no new attempt, still 7

The saved form was rebuilt unchanged with IRA and scheduler dumps. Confirmed: the exchanged stores of the left clamp (+0x31e) follow from the register
exchange. The next block starts by writing r6, so the scheduler issues the store that reads r6 first; with the width in r7, as in retail, the
stores stay in source order. Only the allocation order of the width and the left edge is open.

The inline bool helpers that solved `updateMarkers` cannot solve this one. They change the frequency of the clamp blocks, and even with clamp
blocks of frequency zero the width would only tie with the left edge (12448 each). No justified form was found, so none was compiled.

## Round 31 (2026-12-25, r31-w4): no new attempt, still 7

The remaining r6/r7 exchange is a matter of allocation priority. The width has cost 14776 (four uses of 3112 and 2328 for
the clamps), the left edge 12448, and both have nine conflicts, so the width comes first (1641 against 1383). An exact
tie would give retail's order, but it needs clamp uses of cost zero. Even the minimum frequency of 1 breaks the tie.
A width that lives only inside its block, with its memory slot as equivalent, would also give the order, but it
needs a copy into the clamps that the first CSE pass removes. No source form follows from this, so nothing was compiled.

## Round 32 (r32-w8, 2026-12-25): no form compiled, 7 attempts in total

Retail's rescale code was read again. It loads the width into r7, keeps the half width and then the new left edge in r6, and uses the width
from r7 in both clamps. The top and height follow the same pattern with r5, r9 and sl. The cause is still the one recorded above: the width
(cost 14776) must be allocated after the new left edge (12448), with 9 conflicts each. No source form follows from that.

## Round 33 (r33-w4, 2026-12-25): no form compiled, 7 attempts in total

The saved form was rebuilt unchanged with dumps: 928/928 bytes, 23 different. One new condition from the allocator dump: if both the new left edge
and the new top had a fifth reference in the main block (cost 15560 instead of 12448) that disappears after allocation, the priorities would be 1729 for the left edge,
1641 for the width and 1414 for the top. That is retail's order and keeps the two axes symmetrical.

Tools checked, and why each fails:

- Frequency tools (redundant tests, `if`/`if` in place of `if`/`else`, bool helpers, joined integer results) only change the clamp blocks. At best they give a tie.
- A second local or a copy for the width is removed by the first CSE pass, because both clamp blocks have a single predecessor and belong to its extended block.
- A memory equivalence for the width needs a width that lives in one block only.
- Separate loads in the clamps are merged again by the CSE pass or by the copy propagation of the GCSE pass.

Next step: a source form with one more use of the new left edge and of the new top. None is known.
