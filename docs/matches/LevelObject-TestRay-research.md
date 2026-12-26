# LevelObject::TestRay research

## Update 2026-12-27: matched (r80-w2, attempt 136)

The function is exact in the linked `tu-level-object` unit (0x29fbf4, 7,908 bytes), and the other 73 selected symbols of the unit
stay exact. Four attempts were used in this visit (133 to 136), 136 in total. No unit flag was changed.

Attempt 136 is attempt 129 with three steering statements for the block order, which was all that was left:

| Statement | What it decides |
|---|---|
| `if (obstacle && (&start \|\| physics \|\| sceneNode \|\| highlightNode))` in front of the `switch` | vrp1 folds the second part. The `polygon` side gets 7.52 in place of 7.4999, so block 252 rounds to 8 while 253 stays at 6 and 257 at 59 |
| `if (ground > closest && (&start \|\| objectType == 3))` | vrp1 folds the second part. The first arm is at 22 and the `else` arm (block 294) at 28; the edges of the test stay 50/50 |
| empty `trace` call in front of `*hitNormal = closestNormal` (attempt 132) | block 290 at 16, below block 288 at 19 |

**Inferred source.** Each statement was removed or replaced alone in the matched form and the object compared with retail
(`build/r80/rm.py`, not committed; no attempts). A count of 3 lines is the pool artefact at 0x3f0 and means equal bytes. The test
`info &&` in front of `useMesh` (attempt 115) gave 3 and was removed; the table was measured again without it.

| Inferred | Without it: size, different lines |
|---|---|
| guard `if (info)` and `trace` call behind the vehicle comparison (121) | 7908, 41 |
| condition `info \|\| objectType == 3` round the transform (126) | 7904, 230 |
| local `unusedStart` | 7904, 226 |
| local `unused` | 7908, 23 |
| guard and `trace` call round `reached` (129) | 7908, 29 |
| the `trace` call of that guard alone | 7904, 186 |
| guard round `normal` in the front-hit arm (114) | 7908, 13 |
| the `else trace` of that guard alone | 7908, 9 |
| `trace` call at the head of the `TestPoint` arm | 7914, 2767 |
| guard round `high > position.Z` (122) | 7908, 87 |
| `trace` call at the first `continue` of the `TestPoint` arm | 7916, 129 |
| `trace` call at the second `continue` of the `TestPoint` arm | 7916, 101 |
| second part of `if (obstacle && ...)` | 7908, 399 |
| the same with three pointers in place of four | 7908, 8 |
| second part of `if (ground > closest && ...)` | 7920, 183 |
| the same with `&start` alone | 7920, 183 |
| `trace` call in front of the store to `*hitNormal` | 7908, 83 |

These statements reproduce retail's bytes. They are not evidence of the original wording. Combinations of removals were not tried.

Compiler facts that the match proves (GCC 4.4.0):
- `A && (&reference || p || q || r)` with a reference that was read before and pointer members leaves no code and moves
  0.15 to the power of the number of pointers from the arm of `A` to its other side. That moves a frequency by less than one unit.
- vrp1 does not fold a test of `this` when no read through `this` dominates it (134). The address of a reference works.
- Early SRA names its scalars in the order of the dominator walk. A test added between `if (c)` and its `else` arm that dominates
  the arm puts the arm in front of the other one in that walk, and the operands of commutative operations can change places (135).
- A join with a PHI is copied by the threader as a block of its own, with the rounded frequency of the edge (133). The original
  join stays with one of the edges, so its place in the instruction chain, and with it the reload registers, can change.

The research history follows. Paths of patches and of `LevelObjectTestRay.cpp` in it refer to the former files in
`nonmatching/world`, which are in the Git history.

## State before the match

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_` | 0x29fbf4 | 7908 | [LevelObjectTestRay.cpp](LevelObjectTestRay.cpp) |

The fragment covers the whole body. Zero match credit. It was compiled inside
`src/game/world/LevelObject.cpp` with the flags of unit `tu-level-object`. No other function of the
unit gained a non-relocation difference in any form.

To reproduce it, apply the view changes at the end of this note, insert the fragment directly before
`LevelObject::grabSceneNode`, add the symbol with `{"kind": "code", "address": "0x29fbf5"}` to
`tu-level-object` in `config/android-arm.json`, compile the unit and compare its
sections with retail. The numbers below come from the measure mode of the pool's `tryunit.py`. The
unit was never linked with TestRay selected, so its externals are not in the configuration yet;
`python -m tools.got_generic suggest` lists them.

## Update 2026-12-27 (r80-w2): a source for block 252 (a PHI in the join), attempts 133 onward

### Prediction of attempt 133 (written before the compile)

Form: 129 with `if (obstacle) polygon = 0;` directly in front of `if (obstacle) {...} else if (polygon) {...}`.

Why: the joint scan of this visit (`build/r80/k3.py`) shows that only block 252 may rise: block 253 must stay at 6, block 257
at 59 and the blocks 262, 263, 280 and 281 at 1. A scale of the whole polygon arm is therefore allowed only up to 1.0196. A
block that the threader makes on the 15 percent edge has exactly that pattern: `EDGE_FREQUENCY` rounds 7.5 to 8 and the blocks
behind keep the estimates of the profile pass. Attempt 131 failed because its join held nothing, so its copy was an empty
forwarder and was removed. Here the join holds a PHI of `polygon`. `tree_forwarder_block_p` refuses a block with a PHI, so the
copy is merged with the block of the `polygon` test, and the merged block keeps the frequency of the copy.

Predicted: no second test in the code; block 252 at 8, 253 at 6, 257 at 59, nothing else changed (the `else` structure stays, so
the exits of the `switch` thread as in 129); 7908 bytes, 106 slots, 278 of 290 neighbours. Risk that cannot be calculated: the
new SSA names (blocks 256/259).

**Result of attempt 133: 7912 bytes, 376 different lines (129: 513), 186 chain lines (129: 1), 103 of 106 slots, 278 of 290
neighbours.** The frequencies are the predicted ones (252 at 8, 253 at 6, 257 at 59) and the test leaves no code. The place in
the instruction chain is wrong: the threader keeps the original join for the `polygon` side, so that block stands in front of the
arm of `if (obstacle)`, reload hands out r0 to r3 one step off from there on, and the first block of the arm goes to the end of
the chain. Retail has the block behind the arm. A join behind the arm (the shape of 131 with a PHI) would have the right place,
but it takes the default edge of the `switch` with it: dom1 threads an edge out of a block with one successor and not one out of
a `switch`, and retail's block 248 (the jump to the test of `ground`) exists only because the default edge goes there directly.

### Prediction of attempt 134 (written before the compile)

Form: 129 with three steering statements, all calculated together because the simulation gives the whole order only for the three:
1. `if (moving || !(this || physics || sceneNode))` in place of `if (moving)` behind the shape loop. vrp1 knows that `this` is not
   null and folds the rest away. The profile pass sends 0.15 x 0.15 x 0.15 of the other half to the moving side: 50.17 in place
   of 50, so the `polygon` test comes to 7.525, rounded 8, with 253 at 6.40 and 257 at 59.02 (it must stay below 59.5).
2. `if (ground > closest && (this || objectType == 3))`: 89.2 percent, so the first arm is at 22 (287, 289, 291) and the `else`
   arm at 28 (294) with 295 at 14; the edges of block 286 stay 50/50.
3. the empty `trace` call of attempt 132 in front of the store to `*hitNormal`: block 290 at 16, below 288 at 19.

Simulation (`build/r80/k4.py`): 289 of 289 neighbours in `h.py`, 106 of 106 slots; block 245 at 43 changes nothing.
Predicted: no test of `this`, `physics`, `sceneNode` or `objectType` in the code, 7908 bytes, retail's block order. Risk: the
new SSA names (blocks 256/259).

**Result of attempt 134: 7980 bytes, 633 different lines. The frequencies are the predicted ones, the fold is not.** The
`polygon` test is at 8, the block behind it at 6, the edge search at 59, the first arm at 22, 19, 22, 16, 22, the `else` arm at 28
and 14. But vrp1 of GCC 4.4.0 does not know that `this` is not null when nothing in front of the test reads through it, so all
tests stay in the code. (The matched functions with `if (this)` read a member first.)

### Prediction of attempt 135 (written before the compile)

Form: 134 with `&start` in place of `this` in both conditions. `start` is a reference that is read at the head of the function,
and attempt 124 showed that vrp1 folds `&start || physics`. The pointer estimate is the same, so the frequencies stay those of
134. Predicted: as for 134, with no test left: 7908 bytes, 106 slots, retail's block order. Risk: the SSA names.

**Result of attempt 135: 7908 bytes, 5 different lines (129: 513), 106 of 106 slots, retail's block order.** Three of the five
lines are the known pool artefact (0x3f0 to 0x3f8, no difference). The other two are `mov r1, r9` at 0x1b56 and `mov r0, r8` at
0x1b5a, exchanged in ours: the operands of `otherStart.y + otherEnd.y` in block 251.

Cause (`build/r80/pops.py`, `033t.esra` of 129 and 135): the lower SSA version goes first, and early SRA names its scalars in the
order of the dominator walk from the list of free names. In 129 `otherStart$y`, `otherStart$x`, `otherEnd$y`, `otherEnd$x` get 327,
328, 1821 and 285, in 135 they get 1784, 1783, 1782 and 1781. They are taken exactly 18 places later: the 18 scalars of the
`else` arm of `if (moving)` are named before the moving arm in 135 and behind it in 129. The added tests of (i) stand between
`if (moving)` and its `else` arm and dominate that arm, so the walk reaches it first.

### Prediction of attempt 136 (written before the compile)

Form: 135 with (i) moved into the moving arm, where it does not change the order of the two arms: `if (moving)` as in 129, and
`if (obstacle && (&start || physics || sceneNode || highlightNode))` in front of the `switch`. Four pointer tests lose
0.15^4 = 0.05 percent of 42.5 to the `polygon` test: 7.52, rounded 8; 253 at 6.39, 257 at 58.99, 245 at 42.48 (42 as in 129). With
three pointers the share would be 0.143, too much for block 257 (59.5 is the limit). The arm of `obstacle` is still walked before
the `polygon` arm. Predicted: 327, 328 and 285 for three of the names as in 129, `otherEnd$y` above 1800, so the two lines go: all
lines equal except the pool artefact.

**Result of attempt 136: 7908 bytes, 3 different lines, all of them the pool artefact; the linked run of `tu-level-object` is
exact.** Everything came out as predicted; `otherEnd$y` has the version 1825.

## Update 2026-12-27 (r77-w2): the block order is three frequencies; attempts 130 onward

**State: parked. Three compiles this visit (130, 131, 132), 132 in total. The best form is still attempt 129
(`LevelObjectTestRay-attempt129.patch`): 7908 bytes, 106 of 106 slots, one chain line, 275 of 290 neighbours.** No form of this
visit is better, so no new patch was saved. The visit worked on the block order only, mostly in the simulation of the
block-reordering pass. Its result is that retail's order follows from 129's graph with three frequencies changed, and that two
of the three have no source yet.

### What the simulation shows

Counting: `build/r77/h.py` counts 289 pairs of neighbours and gives 129 277 of them (12 missing). The tools of the earlier
visits count 290 and give 275; the difference is how the three copied blocks are counted. "Full" below is 289 in `h.py`, which
is 286 in `build/r74w3_ev.py`.

1. **Group B is a frequency, not a tie.** Block 110 has a key of the second kind in round 3 (a predecessor ends a trace), so
   block 252 (the `polygon` test, the `else` side of `if (obstacle)`) can never come before it with its plain key of 7. Retail's
   order needs 252 in round 2, which starts at 8 (entry 44): **252 must be exactly 8** (9 and more is worse). Group C comes right
   with the same change (280 of 289).
2. **With 252 at 8, retail's order is reachable from 129's graph** if the heap is allowed to decide ties as retail did
   (`build/r77/tie.py`, 289 of 289; the ties are 11 before 16, then 109, 142, 93, and 318 before 252). No fixed rule for ties
   (first in or last in) gives them, and no state of the real heap gives group D: of all 97020 forests that the seven nodes 93,
   283, 98, 14, 9, 19 and 142 can form just before 283 is taken out, none gives D and 749 give A (`build/r77/shape.py`). So A
   and D need other frequencies too.
3. **The smallest set found that gives all 289** (`build/r77/mv.py`, single moves, pairs and a grid):
   - (i) block 252: 7 to 8;
   - (ii) block 294, the first block of the `else` arm of `if (ground > closest)` (the test `ground > sloped`): 25 to 27..30,
     or 26..28 with block 295 at 13 or 14. Block 295 must stay at 14 or less, the blocks 287, 289 and 291 of the other arm at
     22 or more, and the two edges of block 286 must stay within a tenth of each other (a 44/56 split fails: the trace then
     goes from 286 to 294);
   - (iii) block 290 (the store to `*hitNormal` in the arm of `ground > closest`) below block 288 (the store to `*hitPoint`,
     21): any of 5..20.
   The slot model keeps 106 of 106 for these values (`python build/r74w3_ev.py tr129 "{252:8,290:17,294:27}"`).
   With (ii) and (iii) but without (i) the simulation gives A and D (283); with (i) and (iii) B and C; (iii) alone loses two.
4. **Things that do not work in the simulation:** an extra heap node at any time with any key; any other entry frequency than
   44; scaling the Z tests; scaling the head by 0.95 or 0.96; a heavier arm 286 to 295 as a whole.
5. **Corrections to the r76 section:** retail does have the copy of block 94 behind block 93 (0x2a0fec to 0x2a0ffa); the
   "inserted" blocks 238 and 71 in the output of `build/r76_ord.py` are the copies, which `x.map` gives to the block before them.

### What is certain and what is only possible in retail's graph

Certain (retail's order cannot be had otherwise in the simulation): 252 in round 2; 294 out of the heap before block 19; the
store 290 behind 288 in the order of keys. Only possible: the exact values (8; 27 to 30; 5 to 20), and whether (ii) and (iii) have
one cause.

### Why (i) has no source yet

The tail is exactly 1 percent of the hottest block (the head of the shape loop, 10000; the loop has one exit and the array
`shapes[100]` gives the iteration estimate 100, so the exit edge is 100 of 10000). `build/r59/r59g.py` gives the exact values:
block 315 of the profile pass 100.0, 318 50.0, 319 42.5, 328 (`polygon`) 7.5, and `sreal` always cuts down, so every exact half
of the tail is rounded down (42, 7, 14, 12). A block made after the profile pass gets `EDGE_FREQUENCY`, which rounds half up:
block 318 of the final graph (8, a threading copy behind block 223 at 15) next to block 224 (7) shows both in 129. So 252 at 8
means one of two things:
- the `polygon` test is, in retail's source, a block that is made after the profile pass on the 15 percent edge (a copy of a
  join that the threader makes, with statements in it). Attempts 130 and 131 tried the plain second test of `obstacle` and
  failed, see below;
- or the whole stream outside the shape loop is a little above 100. With an iteration estimate of 99 the exit edge is 101 of
  10000 and every block outside the loop grows by 1.01 percent: the blocks at 100 go to 101, those at 50 to 51, and all exact
  halves round up (245 at 43, 252 at 8, 285 at 15, 292 and 295 at 13). The simulation gives groups B and C and 106 of 106 slots
  for that graph too (the values are in `build/r77/t101.txt`), and (ii) and (iii) then give 289 with 294 at 27 or 28. No
  source for an estimate of 99 was found: the estimate is 99 + 1 for an array of 100 indexed from 0, and the size 100 is in
  retail's code.

### Why (ii) has no source yet

The first block of the `else` arm must be heavier than its 50 percent edge, with the edge itself still near 50 percent. That
needs a second way into the block at the profile pass that is gone later. A folded pointer test joined to `ground > closest`
with `&&` gives 28.75 for the `else` arm but 21.25 for the other one, which then falls below the limit of round 1 (22). The
`continue` predictor (44/56) fails by the rule of the tenth. One folded test with about 88 to 94 percent between the store to
`*hitPoint` and the test of `hitNormal`, whose false side would run into the `else` arm, would give (ii) and (iii) at once
(289 at 22 or 23, 290 at 19 or 20, 294 at 27); no natural statement has that shape.

### The attempts


### Prediction of attempt 130 (written before the compile)

Form: 129 with `if (obstacle) {...} if (!obstacle && polygon) {...}` in place of `if (obstacle) {...} else if (polygon) {...}`
(line 1548 of `tr129.cpp`). Nothing else changes.

Why: the search of this visit (below) shows that retail's order needs block 252 (the `polygon` test, the `else` arm of
`if (obstacle)`) in round 2 of the pass, that is at 8 and not at 7. The profile pass gives it 15 percent of 50 in `sreal`, 7.4999,
cut to 7 (`040t.profile` of 129: block 318 at 50, block 328 at 7). A block that is created after the profile pass gets its
frequency from `EDGE_FREQUENCY`, which rounds: (50 x 1500 + 5000) / 10000 = 8. FINDINGS71 has the mechanism: the block behind a
threaded second test with no other way in is merged into the copy of the join and takes the frequency of its way in.

Predicted: vrp1 threads the second test of `obstacle` on every edge and no test is left; block 252 at 8, 253 and what follows
unchanged (6, 2, ...); 7908 bytes; 106 slots (model: `python build/r74w3_ev.py tr129 "{252:8}"`); neighbours 278 of 290 in the
count of the earlier visits (groups C right, B still wrong by the tie of 252 with 318 at 8; A and D unchanged). Risk that cannot
be calculated: new SSA names at the join (fact 6 of r76), which can bring the four lines of blocks 256/259 back.

**Result of attempt 130: 7840 bytes, 1025 lines; the prediction was wrong.** The front end folds `!obstacle && polygon` into one
test without a branch between the two parts (`if (polygon != 0B & obstacle == 0B != 0)` in `132t.final_cleanup`; both operands
are simple and have no side effects). There is then no test of `obstacle` alone that vrp1 could thread, the combined test stays in
the code and gets other probabilities (blocks 252 to 254 at 12, 10, 25; the edge loop at 231 instead of 59). Source
`build/r37/tr130.cpp`, comparison `build/r37/tr130.cmp`.

### Prediction of attempt 131 (written before the compile)

Form: 129 with `if (obstacle) {...} if (!obstacle) { if (polygon) {...} }`. The nested form keeps the two tests in two
statements, so the first is a test of `obstacle` alone at the join.

Predicted: vrp1 threads `if (!obstacle)` on every edge (from the arm of `if (obstacle)` to behind the statement, from its `else`
edge to the `polygon` test) and no code is left of it; the `polygon` test (252) gets the frequency of its only way in,
`EDGE_FREQUENCY` of the 15 percent edge of block 244 = 8; the blocks behind it keep theirs or rise by one; 7908 bytes; 106 slots;
neighbours rise by the three of group C. Risks: the profile pass gives the join block the full 50 and the `polygon` side 15
percent of it, so the blocks behind `polygon` could come out differently from 129 (253 at 6 comes from 7.4999 x 85 percent, the
same here); SSA names at the join (blocks 256/259).

**Result of attempt 131: 7904 bytes, 515 lines; the test is threaded as predicted, the frequency is not as predicted.** vrp1
threads `if (!obstacle)` away and no test is left, but block 252 stays at 7 (`build/r37/tr131.show`): the join block holds
nothing but the test, so its copy is an empty block that is removed, and the `polygon` block that is left is the one of the
profile pass (15 percent of 50 in `sreal`, 7). The rule of FINDINGS71 needs statements in the join. Two side effects: the 4-byte
block 248 of 129 (frequency 4, the end of one `switch` case) is gone, because the cases now jump to the same place, and the
block of `ground == 1.0f` falls from 51 to 47. The form is worse than 129 and is not kept as a patch.

### Prediction of attempt 132 (written before the compile)

Form: 129 with an empty `trace(RayTrace<int>::event);` (inferred; the call that this form already has in six places and that
the unit has as `trace(PhysicTrace<int>::event)`) in front of `*hitNormal = closestNormal;`, the two statements in braces.

Why: every solution of the search needs block 290 (this store) below block 288 (the store to `*hitPoint`, 21). A call in the
guarded block joins the call predictor with the pointer predictor: 69.83 percent, 25 x 0.6983 = 17.

Predicted: 7908 bytes and the same code as 129 apart from the block order (the call is empty and is inlined after the profile
pass); block 290 at 17, edge 289 to 290 at 6983, all other blocks as in 129; 106 slots; neighbours two fewer than 129 in the
simulation (275 against 277 of 289: the change alone moves blocks 288 to 290, it pays only together with block 294 at 27).
The compile is made to see whether the mechanism gives 17 and leaves slots and names alone.

**Result of attempt 132: 7920 bytes, 541 lines; the prediction was right.** Block 290 is at 17 and the edge from 289 at 6983,
no other block or edge changes (`build/r37/tr132.show` against `tr129.show`); 106 of 106 slots, one chain line, the names of
blocks 256/259 as in 129; 273 of 290 neighbours, two fewer than 129 as the simulation said. The 12 bytes more are branches of
the changed order. So (iii) has a form that costs one inferred statement and changes nothing else; it is worth compiling again
only together with a form for (ii).

### Next steps

1. Find the source for (i). The two readings above can be told apart in retail only through the order, so try the cheaper one
   first: a form in which the `polygon` test stands in a join with statements that the threader copies for the `else` edge of
   `if (obstacle)`. The nested second test (131) is threaded but leaves the block of the profile pass.
2. Find the source for (ii): a second way into the block of `ground > sloped` that exists at the profile pass and is gone
   later, weight 2 to 5 of 50, without lowering the blocks 287, 289 and 291 below 22.
3. Then add the `trace` call of attempt 132 for (iii), or a form for (ii) that lowers 290 by itself.
4. The simulation tools are in `build/r77/`: `h.py` (graph of a tag, run, groups A to D), `mv.py` (moves `F` frequency, `E` edge
   probability, `S`/`R`/`P` edge order, `K` forwarder block, `N` chain position, `Z` size; `ev(list of moves)`), `pair.py` (search
   over pairs on a base), `tie.py` (heap with retail's ties), `tree.py` and `shape.py` (heap forests), `hl.py` (log of heap
   operations). A run takes 3 ms. The dump folders of 130, 131 and 132 were deleted; sources, comparisons and block lists are
   `build/r37/tr130.cpp` to `tr132.cpp`, `.cmp`, `.show`.

## Update 2026-12-27 (r76-w3): the last slot by references; the window "block 74 at 43 tens" is open again with block 83; attempts 126 onward

(Summary at the end of the visit; the sections below were written during the visit, each prediction before its compile.)

**Summary of the visit.** Four attempts (126 to 129), two unused; 129 in total. New best form: **attempt 129**
([patch](LevelObjectTestRay-attempt129.patch), source `build/r37/tr129.cpp`, dumps `build/r37/tr129`): 7908 bytes,
513 different lines (122: 519), **106 of 106 slots** (122: 105), 275 of 290 neighbours (unchanged), one chain line (the
pool artefact of block 18; 122: 7). The instruction chain of 129 equals retail except for the order of the blocks.

| Attempt | Change | Bytes | Different lines | Slots | Neighbours | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 126 | 122 with `if (info \|\| objectType == 3)` round the load of the transform | 7908 | 535 | 104 (r1752 right, r1791/r1792 exchanged, as predicted) | 275 | 25 |
| 127 | 126 with `if (info) fraction = ...` | 7900 | 659 | 104 | 269 | not counted (prediction wrong) |
| 128 | 126 with `trace(RayTrace<int>::event); if (info) fraction = ...` | 7908 | 521 | 106 | 275 | 7 |
| 129 | 128 with the guard round a local, the store of `fraction` outside | 7908 | 513 | 106 | 275 | 1 |

Main cause left: the block order, 15 neighbours, every one a tie between equal keys in the heap of the block-order pass
(work item 2 below). No form was compiled for it: every frequency that the model wants there (block 16 at 23 or 24,
block 252 at 8) would need one more steering statement without a natural source, the largest gain calculated for one
statement is 3 neighbours, and six neighbours (the chain of block 93) are reached by no frequency or probability tried.

**Inferred statements of 129, in addition to those of 122** (all steering, none has a natural source; each is marked
in the source):
1. `const b2XForm* xf = 0; if (info || objectType == 3) { ... xf = &shapes[i]->GetBody()->GetXForm(); }` in front of the
   first `TestSegment`: a pointer local and a condition whose first operand vrp1 folds (`info` was read above). It
   puts block 74 at 434 (89.2 percent of 486), which makes r1752 weigh 83 between the pair r1184/r1188 (84) and r135 (82).
2. `float reached = 0.0f; trace(RayTrace<int>::event); if (info) reached = (point - position).getLength();
   fraction = reached / line.getLength();` in the `intersectLine` arm: a local, an empty call and a folded guard. It
   puts block 83 at 31 (69.83 percent of 45), which keeps r1791 (108) in front of r1792 (107).
Neither removes or adds an instruction. Removing 2 gives 126 (104 slots); removing 1 gives the slots of 122 with block
83 lowered, not compiled.

**Correction to r73:** the figure "block 83 at 38 (85 percent)" for a guard `if (info)` as the first statement of that
arm is wrong. The arm's 29 percent comes from the call in its first block; a guard as first statement takes the call
out of the first block, and the arm rises to 54 (attempt 127). With a call in front of the guard the arm keeps 45 and
the guarded block gets 69.83 percent, 31.

### Result of 129

7908 bytes, 513 different lines, **106 of 106 slots**, 275 neighbours, 1 chain line. As predicted: `__aeabi_fcmpgt` with
`adds r1, r5` / `mov r0, fp`, block 83 at 31, every slot right. Better than predicted: the four lines of blocks 256/259
are gone as well (the PHI of `reached` moved the free list of SSA versions, and the partition of `closest` keeps the
base variable as in retail). This was not calculable; it can move again with any statement that makes a new SSA name.

### Work item 2: the block order (model on 129's own graph)

Tools: `build/r76_ord.py tr129 ["{block: freq}"]` (retail order against the simulated one), `build/r74w3_ev.py`,
`build/r76_scan.py` (one block at a time to other frequencies), `build/r76_prob.py` (one block's two edge
probabilities replaced), `build/r76_flip.py` (successor list of one block reversed), `build/r76_tie.py` (heap replaced
by a queue with first-in or last-in ties). The simulation reproduces 129's own order exactly, so the differences below
are differences of the graph, not of the model.

The 15 neighbours fall into four groups. In each, the blocks concerned start traces of their own and have the same key
(`-frequency`), so the order in which the heap gives them out decides; no trace join differs inside a trace.

| Group | Retail | 129 | Key | Relation that would decide it | Neighbours |
| --- | --- | --- | --- | --- | --- |
| A: the three arms of the bounds (X `else`, Y `else`, Z) | 19, 11, 16 | 19, 16, 11 | 19, 11, 16 all at 25 | block 16 below block 11: 16 at 23 or 24 (11 at 26 is wrong: it goes in front of 19) | 2 |
| B: `else if (polygon)` against the capping arm | [318, 236], 252 to 262, later 110 to 119 behind 282 | 110 to 251 in front of 252 | 252 at 7 (50 x 0.15 = 7.4999, cut), 110 at 7 | 252 above 110: 252 at 8 exactly (9 and above are worse, 272) | 3 |
| C: the two orientation blocks and 240/255 | 263 in front of 240 | 240, 263 exchanged round 255 | 263 and 281 at 1 | appears only once A and B are right; then 164 at 101 to 116, or 241 at 93 or 98, or 318 at 9 or 10 | 3 |
| D: block 93 (`position.Z + step.Z > high`) and the chain 142 to 150 | 109, 121 directly behind 16; 142 to 150 and 93 behind 179 | 93, the copy of 94, 142 to 150 in front of 109 | 93, 142, 109 all at 23 | none found | 6 (and 1 with C) |

Calculated with the model, slots 106 in every row: {16:23} or {16:24} 277; {252:8} 278; both 280; with {241:93} or
{164:101} or {318:9} 283; with 93 at 22 still 283 (93 moves behind 179 but the copy of 94 and the chain 142 to 150 stay);
109 at 24 is worse (273). A full scan of single blocks (each to plus and minus 1 and 2 and to the factors 0.85, 0.933,
0.6983, 0.892 and their inverses) on the base, on {16:23, 252:8} and on {16:23, 252:8, 241:93} finds nothing beyond
these (the last finds only 294 at 26, 284). The scan of edge probabilities finds two settings worth 3 (block 110 or
block 232 at 6.7/93.3 instead of 50/50) and none for group D. Reversing the successor list of any one block changes
nothing or makes it worse (best 273; block 19 gives 266). A heap with first-in ties gives 256, with last-in ties 276
(one more than the real heap, different groups right), so retail's order is not a plain tie rule either.

What this means: groups A and B need a frequency one or two units away from an estimate that the source gives
directly (25 = half of 50; 7 = 15 percent of 50), and the retail ties say that the retail graph had either other
frequencies there or the same frequencies with another history of the heap (the order in which the blocks were put in
and re-keyed, which depends on the edge lists of blocks far away). Group D needs the chain 142 to 150 and block 93 to
leave the heap after 109 while all three have the key 23; no frequency does it, so it is the history of the heap. The
edge lists come from the order of the statements and from the jump threading, so a different shape of the tests in the
Z part (lines 1211 to 1304 of `tr129.cpp`: `if (backHit)`, `position.Z + step.Z > high`, the two
`low == kNoLow || high == kNoHigh` tests) is the place to look, not a frequency.

### Why attempts 130 and 131 were not used

The only forms with a calculated gain are one more folded guard for block 16 (93.3 percent of 25 is 23: plus 2) and
nothing for block 252 (8 is above the estimate; a guard only lowers). Plus 2 neighbours for one more inferred statement,
with the risk that the SSA versions move and the four lines of blocks 256/259 come back, is no step towards a match
while group D has no explanation.

### New compiler facts (each read in the dumps of an attempt)

1. The last slot is a matter of block 74 alone: r1752 is the address of `reversed`, its five references are fixed by
   the retail listing (four in block 30, one in block 74), so only the frequency of block 74 moves its weight.
2. `if (P || Q)` with P folded by vrp1 leaves the first block at p(P) + (1 - p(P)) x p(Q) of the estimate; with a
   pointer P and an integer `==` Q that is 85 + 15 x 28 = 89.2 percent. Q must hold a memory load, or the front end
   joins the two tests into one `|` and the estimate is that of one test.
3. A guard as the first statement of an arm changes the arm's own estimate when the arm's first block held the call
   that gave the estimate (127). An empty inline call in front of the guard keeps the call estimate, because the
   profile is estimated before the call is inlined (128).
4. A pointer guard round a block with a call gets 69.83 percent (pointer and call estimates combined).
5. A store inside a folded guard with the reload behind the join is replaced by dom1 instead of FRE, and dom1 folds the
   comparison that uses it again; `tree_swap_operands_p` may then exchange the operands (`fcmplt` for `fcmpgt`). Keep
   the store and the reload in one block (129).
6. Any new PHI or assert moves the free list of SSA versions, and with it which partition of a variable keeps the base
   name; in this function that decides an equal-cost choice between fp and r9 in blocks 256/259 (126 and 128 against
   129). It is not predictable from the source.

### Next steps

1. Start from 129. Do not spend attempts on the slots again; they are right.
2. Group D first: compare the edge lists and the copies in `193r.bbro` of 129 with what retail's layout implies for the
   Z part (which block is the fall-through of 90, whether 94 is copied at all in retail: retail has 93 behind 150 with
   no copy of 94 next to it). A different nesting of `if (backHit) ... if (position.Z + step.Z > high)` that makes the
   same instructions is the candidate; calculate it with `build/r76_ord.py` on a graph edited by hand before compiling.
3. Groups A and B only after D, and only if a source form gives 16 below 11 or 252 above 110 without a new statement
   (for A: the order of the `else` arms in the heap follows the order in which 9 and 14 end their traces).
4. Watch the chain lines of blocks 256/259 after every change (fact 6).

### Tools of this visit (untracked, `build/`)

`r76_refs.py` (references, slot and weight of a pseudo), `r76_ins.py` (instructions that mention a pseudo; use
`164r.dce`, not `178r.ira`), `r76_what2.py` (allocator replay with other block frequencies; agrees with the dump for the
first 105 of 406 pushes only), `r76_pop.py`, `r76_names.py`, `r76_new.py` (SSA names new between two tree dumps),
`r76_ord.py`, `r76_scan.py`, `r76_prob.py`, `r76_flip.py`, `r76_tie.py`, `r76_seq.py`.

### Predictions and results, as written during the visit

### Work item 1: what r1752 is, and its references (dumps of 122, `134r.expand`, `164r.dce`, `178r.ira`)

- **r1752 is the address of `reversed`** (`sfp - 300`), not of `segment`; the address of `segment` is r1753 (`sfp - 284`, slot 72,
  sum 165). Both are made by an RTL pass between expand and `164r.dce` (expand computes `sfp - 300` four times, once per member
  store; the common subexpression pass keeps one register).
- The five references of r1752 (`python build/r76_ins.py build/r37/tr122/x.cpp.164r.dce 1752`):

  | Insn | Block | Statement | What |
  | --- | --- | --- | --- |
  | 827 | 30 | `reversed.p1.x = segment.p2.x` (1098) | the definition `r1752 = sfp - 300`; the store of p1.x itself (insn 828) uses `sfp - 300` directly and does not count |
  | 831 | 30 | `reversed.p1.y = ...` | `mem(r1752 + 4)` |
  | 834 | 30 | `reversed.p2.x = ...` | `mem(r1752 + 8)` |
  | 837 | 30 | `reversed.p2.y = ...` | `mem(r1752 + 12)` |
  | 1175 | 74 | second `TestSegment` call (1163) | the fifth argument, stored to `[sp]` |

- **Retail's listing fixes all five.** 0x2a0054 to 0x2a006a: `add r1, sp` (700), `str r0, [r1, #4]`, `str r1, [sp, #100]`,
  `str r6, [sp, #700]`, `str r2, [r1, #8]`, `str r3, [r1, #12]`; 0x2a05d8 `ldr r2, [sp, #100]`. The three stores through r1 need
  the pseudo as their base (a store with `sfp` as base would be `str rX, [sp, #704]`), the p1.x store is direct as in ours, and
  the whole of 0x2a0010 to 0x2a006e is one block without a jump target. A second pseudo (a copy that is spilled while the
  first keeps r1) would give the same instructions, but its sum would be 10 + 48 = 58 or 30 + 48 = 78, both below r135 (82).
  **So no spelling of the initialisation of `segment` and `reversed` can change the sum 4t + b: the instructions that retail
  has are the references.** Member by member, constructors, `Set`, whole assignment or a helper all end in these stores or
  in other instructions.
- The pair r1184/r1188: SF values of the capsule block (block 203), each a call result that is spilled across the next call
  (insns 2558/2578 and 2581/2644), two references each, 4 x 21 = 84. They share a slot because their live ranges do not
  cross (`Coalescing spilled allocnos a647r1188->a668r1184`); r1189, r1185, r1192 and r1182 of the same block (42 each) are in
  other slots. Retail's slot 96 has exactly these four accesses (0x2a02ae, 0x2a02d6, 0x2a02e0, 0x2a0354). A third member
  would need a sum of 5 to 13 and conflicts with every earlier set; none exists (the small ones, 2 to 20, all join the first
  sets), and three members of 42 would be 126, in front of r1791.
- r135 is the GOT base: five references in block 2 (44), one in block 7, two in block 17, one each in blocks 18, 203, 209
  and 250: 20 + 10 + 20 + 5 + 21 + 5 + 1 = 82. Every one is a visible GOT load in retail.
- `178r.ira` prints the slot order itself (`Slot 17` r328 + r396 98, `Slot 18` r1752 88, `Slot 19` the pair 84, `Slot 20`
  r135 82); the model agrees with it.
- **What follows:** with the references fixed, 4t + b = 83 has only the two frequency solutions, and t = 9 is closed by r75.
  **b = 43 (block 74 at 430 to 439) was closed by r74 because r1791 and r1792 change places; that holds only with block 81
  at 155 and block 83 at 45.** r1791 (`&fraction`) is 9 + tens(74) + tens(81) + 41, r1792 (`&point`) is
  9 + 4 x tens(81) + 3 x tens(83) + 3 x tens(85) + 26 (r71 had this). `python build/r74w3_ev.py tr122 "{74:433,83:38}"` and
  `"{74:433,81:132}"`: **106 of 106 slots, 275 neighbours**; both together 104 (r1792 falls below `minBottom`).
- What gives block 74 a factor of 0.885 to 0.903 (r73 had no factor): **a folded test with two ways in**, `if (P || Q)` with
  P the known pointer (85 percent, the guarded block holds no call) and Q an integer equality or a sign test on a member
  load (28 or 27 percent): 85 + 15 x 28 = 89.2 percent, 486 x 0.892 = 433.5. (r75 used the same shape for block 30 with a
  pointer as Q.) Other sums: Q a null test 87.25 (424), Q a flag 92.5 (450), P against a call 69.83 with Q an early return
  88.2 (429), with Q a call 91.3; a single test with a `continue` on the other side 87.8 (427), with a `goto` 93.0; a loop
  exit 91 (442). Only the two integer estimates are inside.
- Allocator replay (`python build/r76_what2.py tr122 "{76:(486,433),85:(45,38)}"`, the references of all pseudos from
  `164r.dce`, costs changed by 8 per reference and ten): `backHit` (r840) falls from 696 to 656 and is pushed six places
  earlier, in front of r330, r459 and r325; r348 (40) seven places earlier; r1281 stays in front of `moving` (both priority
  7). The replay agrees with the dump only for the first 105 pushes, so it cannot say which register `backHit` gets.

### Prediction of attempt 126 (written before the compile)

**126: 122 with the load of `xf` under a folded condition with two ways in:**
`const b2XForm* xf = 0; if (info || objectType == 3) { b2Vec2 unusedStart; xf = &shapes[i]->GetBody()->GetXForm(); }
b2Vec2 unused; ... TestSegment(*xf, ...)`. One change against 122; inferred (steering only).
Calculated: the test of `info` has 85/15 (no call in either successor), the test of `objectType` 28/72 (integer equality
with a constant that is not 0), the guarded block 0.892 x 486 = 433; the block of the label of `unused` and everything
behind keep 486. vrp1 folds the first test (`info->low` is read above), the second is unreachable; the empty constructor
keeps the guarded block apart from the kept copy of the flag's test (99).
Model (`python build/r74w3_ev.py tr122 "{74:433}"`): 104 of 106 slots: r1752 at `[sp, #100]` (right), **r1791 and r1792
exchanged** (108 against 110; slots 80 and 84), 275 neighbours. This is the first of two changes; alone it is worse.
Prediction: no test of `info` or `objectType` in the code; `040t.profile` 85/15 and 28/72; block 74 at 433 in the RTL;
r1752 weighs 83 and stands behind the pair; r1791 108, r1792 110; 7908 bytes; 275 neighbours; chain lines: the six of
96/100 go, the lines of slots 80/84 come (about 20). Not safe: the register of `backHit` (sl in retail; its cost falls by
40), and the names of early SRA (the PHI of `xf` and the temporaries of the second test are new: the two lines of block
251 may come back).

Result of 126: 7908 bytes, 535 different lines, 104 of 106 slots, 275 neighbours, 25 chain lines. As predicted: no test left,
block 74 at 434 in the RTL and in the allocator, r1752 weighs 83 and is at `[sp, #100]` (the six lines of 96/100 are gone),
r1791 108 and r1792 110 exchanged (20 lines of slots 80/84), `backHit` keeps sl. Not predicted in kind, but named as a risk:
four lines in blocks 256/259 (`mov fp, sl` / `mov r9, r5` exchanged, the edge search). Cause (`python build/r76_names.py`,
`python build/r76_pop.py tr122 tr126`, `python build/r76_new.py tr126 069t.tailr2 070t.ch`): the loop header copy (`070t.ch`)
makes the PHI of `closest` for the outer loop from the free list of SSA versions; 122 gets version 216 (a `shapes[i]` load
that copyprop2 freed), 126 gets 509. With 509 the hot partition of `closest` is no longer the one with the lowest version,
so out-of-SSA gives the plain variable (pseudo 410) to the hot partition and the temporary (`closest.2359`, pseudo 194) to
the other; in region l4 the two allocnos of cost 64 (`sloped.2276` r212 and `closest`) are a tie that the pseudo number
decides, and r9/fp change places. The free list is permuted by vrp1 (it takes the assert names from the list and gives
them back in another order); the new condition adds three names (the PHI of `xf`, the load of `objectType` and its cast)
and the asserts of `info` on both edges. All 26 names that `ch` makes have other versions than in 122.

### Prediction of attempt 127 (written before the compile)

**127: 126 with a folded guard round the first statement of the arm behind `intersectLine`:**
`if (info) fraction = (point - position).getLength() / line.getLength();`. One change against 126; inferred (steering only).
It is next step 3 of r73 and the second half of the pair of this visit. Block 83 is chosen over block 81 because a guard
of block 81 would have to stand in front of the `collisionMeshData` test (the arm's first statement is a declaration) and
then lowers block 83 as well, and both together lose r1792 against `minBottom` (model: 104).
Calculated: the first block of the guarded statement holds no call (the subtraction and the constructor of the
temporary), so the guard has 85 percent: 0.85 x 45 = 38; the test `closest > fraction` behind it keeps 45. r1792 weighs
9 + 60 + 3 x 3 + 3 + 26 = 107, r1791 108.
Model (`python build/r74w3_ev.py tr122 "{74:433,83:38}"`): **106 of 106 slots**, 275 neighbours.
Prediction: no test of `info` in the code; block 83 at 38 in the RTL; r1791 at slot 80 and r1792 at slot 84; all 106 slots;
7908 bytes; 275 neighbours; chain lines: the artefact of block 18, and the four of blocks 256/259 unless the versions move
again (the guard adds asserts of `info`, so the free list changes once more; which way cannot be calculated here). r348
(the length, cost 64 to 40) is pushed seven places earlier among the allocnos of priority 1, which should not matter.

Result of 127: 7900 bytes, 659 different lines, 104 of 106 slots, 269 neighbours. **The prediction was wrong, my error:**
block 83 has 54, not 38, and the block of `*hitPoint = point` 33 (19). `040t.profile` of 122 shows why (I had not read it
before the compile): the first block of the arm holds the `sqrt` call of the inlined `getLength()`, and that call is what
gives the arm 29 percent of the `intersectLine` test. With the guard as the arm's first block the test has no call
estimate (50 percent, 77.5), and the guard has 69.83 (its guarded block holds the call): 54. The number "38 (85 percent)"
of r73 for this block has the same error. Not kept.

### Prediction of attempt 128 (written before the compile)

**128: 126 with an empty call in front of the guard of 127:**
`trace(RayTrace<int>::event); if (info) fraction = (point - position).getLength() / line.getLength();`.
One change against 126 (the guard of block 83, now with the call that keeps the arm's estimate); two inferred statements.
Read in `040t.profile` of 122 first: block 115 (the `intersectLine` test, 155) to block 116 at 29 percent (45), block 116
holds `sqrt`; block 117 (the label of the temporary, the second `sqrt`, the test `closest > fraction`) 45; the blocks
behind 22, 22, 19.
Calculated: the first block of the arm is now [the `trace` call, the test of `info`]: it holds a call, so the arm keeps 29
percent (45); the guarded block holds `sqrt`, so the guard has 69.83 percent: 31; the test `closest > fraction` behind
the guard is a join and keeps 45, the blocks behind it 22, 22, 19. After the call is inlined (empty) and vrp1 has folded
the guard, the first block is empty and the guarded block leads: RTL block 83 at 31. r1792 weighs 9 + 60 + 9 + 3 + 26 =
107, r1791 108.
Model (`python build/r74w3_ev.py tr122 "{74:433,83:31}"`): **106 of 106 slots**, 275 neighbours.
Prediction: no call and no test left; `040t.profile`: 45 at the arm's first block, 31 at the guarded block, 45 behind;
block 83 at 31 in the RTL; all 106 slots; 7908 bytes; 275 neighbours; chain lines: the artefact of block 18 and the four
of blocks 256/259 unless the SSA versions move again (not calculable here).

Result of 128: 7908 bytes, 521 different lines, **106 of 106 slots**, 275 neighbours, 7 chain lines. As predicted: no call
and no test left, block 83 at 31 in the RTL, r1791 (108) at slot 80 and r1792 (107) at slot 84, every slot right; the
four lines of blocks 256/259 stay (the versions are those of 126). Not predicted: two lines in block 83. Retail calls
`__aeabi_fcmpgt(closest, fraction)` (`adds r1, r5` / `mov r0, fp`), 128 calls `__aeabi_fcmplt(fraction, closest)`
(`mov r1, fp`). Cause: the store of `fraction` is inside the guard and its reload behind the join, so FRE (061) cannot
replace the reload as it does in 122; dom1 (075) does it after the fold and folds the comparison again, and by then the
name of `closest` in that block has a higher version than the quotient's, so the operands are exchanged
(`tree_swap_operands_p`). In 122 the comparison is never folded again.

### Prediction of attempt 129 (written before the compile)

**129: 128 with the store of `fraction` outside the guard:**
`float reached = 0.0f; trace(RayTrace<int>::event); if (info) reached = (point - position).getLength();
fraction = reached / line.getLength();`. One change against 128 (which statement the guard holds); three inferred
statements against 126 (the local, the call, the guard).
Calculated: the guarded block holds the first `sqrt`, so the frequencies are those of 128 (45, 31, 45 behind). The store
of `fraction` and its reload stand in one block again, FRE replaces the reload as in 122 and the comparison keeps
`closest > fraction`. New: the PHI of `reached` (one SSA name until vrp1 folds the guard).
Prediction: `__aeabi_fcmpgt` with `adds r1, r5` / `mov r0, fp` as in retail; block 83 at 31; 106 of 106 slots; 7908 bytes;
275 neighbours; chain lines: the artefact of block 18, and the four of blocks 256/259 unless the versions move (the PHI
changes the free list again; not calculable here).

## Update 2026-12-27 (r75-w3): block 30 at 90 to 99 costs `world` its register; attempts 123 to 125

Total attempts: 125. Three of the six allowed attempts of this visit were used (123 to 125); for the other three no form was
left that the calculation supports. None matches and none is better than 122, which stays the best form (7908 bytes, 519
different lines, 105 of 106 slots, 275 neighbours, 7 chain lines). The best new form is 123
([LevelObjectTestRay-attempt123.patch](LevelObjectTestRay-attempt123.patch), a patch against `LevelObjectTestRay.cpp` like the
others): 7908 bytes, 519 different lines, 105 of 106 slots, 273 neighbours, 9 chain lines; it is 122 with the pointer form of
the TestPoint flag and has the block of the `TestSegment` calls at 478. The unit and the configuration were never changed.
Several compiles died with the Cygwin fork error (`vfork: Resource temporarily unavailable`, no object file) and were repeated
unchanged; those are no attempts. Four toy files (`build/r75/toy1.cpp` to `toy4.cpp`, generic experiments about the profile,
no forms of TestRay) were compiled; they are no attempts either.

| Attempt | Change (one each) | Bytes | Different lines | Slots | Neighbours | Chain lines | Prediction held |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 123 | 122 + pointer `crossed` (`trace` in front of the first label, none at the head of the TestPoint arm) | 7908 | 519 | 105 of 106 | 273 | 9 | yes (block 74 at 478, `GetBody()` in r2, 105 slots; the two lines of block 251 came back as allowed for) |
| 124 | 123 + folded test with two ways in round the `Query` call (`if (&start \|\| physics) { b2Vec2 unusedQuery; count = ...; }`) | 7908 | 542 | 105 of 105 (one slot less) | 273 | 29 | frequencies and slot order yes (block 30 at 95, r1752 at `[sp, #100]`); **no** for the result: `world` lost its register |
| 125 | 124 + the same folded test round the rest of the `moving` arm | 7912 | 618 | 105 of 105 | 273 | 90 | frequencies yes (27/28/29/30 at 49/24/49/95), `world` has a register again; **no** for the result: the values of block 27 lose theirs |

### Work item 1: what gives block 30 at 90 to 99, and what it costs

1. **Flow that is lost in front of the call cannot lower block 30.** The header of the shape loop is the largest frequency and
   is set to 10000, so block 30 (its preheader's predecessor) is always 100; an early return or a `continue` in front makes
   the blocks in front larger (105 and so on) and leaves block 30. Only a block that keeps the estimate of a folded test can
   be lower than the blocks round it.
2. **Estimates that a folded test can leave at the block of the call** (calculated, then checked in the toys): a pointer
   guard round a call 69.83 (70); with a call on the other side 85; an FP `!=` with a call on the other side 90 (no such
   value exists there); `__builtin_expect` 99 (not allowed); the rounding of the switch cannot reach the block (it is a join
   of the function's own flow); 101 loop iterations would give 99 everywhere outside, but `shapes` has 100 elements (the
   `memset` of 400 bytes). **`if (P || Q)` with P a known pointer and Q a member load: 69.83 + 30.17 x 0.85 = 95.47**, with a
   call on the other side 97.98. These two are the only values in 90 to 99 that the rules give. `&start || &direction` does
   not work: the front end joins two plain tests into one `|` (29 percent).
3. **The folded test must not stand in a block with PHIs, or the block needs a label.** The test stands at the join behind
   `if (moving)`. After the fold the join is merged with the guarded block and keeps the join's 100 (toy 2). With an empty
   constructor local at the head of the guarded block the label keeps them apart and the block keeps 95 down to the RTL
   (toy 3; 124 confirms it in TestRay: block 30 at 95, preheader 99, no test in the code).
4. **What it does to the head: `world` loses its register (124).** `world` (r416) has two references, in block 7 (100) and
   in block 30: its cost is 160 with block 30 at 100 and 152 with block 30 at 90 to 99. The address of the capsule's end
   (r695, three references in block 27 at 50 and two in block 28 at 25) costs 152. Retail has `world` in fp and r695 in
   `[sp, #36]`. At 152 against 152 `world` is spilled (pushed with priority 7 against 10 in 124; 9 against 8 in 123).
   So block 30 at 9 tens needs r695 below 152: block 27 at 4 tens or block 28 at 1 ten.
5. **Block 27 at 4 tens breaks the head too (125).** With the rest of the `moving` arm at 95.5 percent (blocks 27 and 29 at
   49, block 28 at 24) `world` keeps a register (cost 152 against 128), but the values of block 27 (`from`, `to`, the
   addresses) are now cheaper than their rivals: `[sp, #36]` is used inside block 27, r8/r9/sl/fp rotate, 90 chain lines.
   **So blocks 27 and 29 must stay at 5 tens**, and the only place left is block 28 (`margin *= radius; delta -= margin;`)
   at 10 to 19, that is 20 to 39 percent of block 27. The block order needs it in line between 27 and 29, and bbro keeps a
   block of that triangle in line only if twice its frequency is at least the frequency of the edge round it: p >= 1/3.
   **Block 28 would have to be at 33.3 to 39.9 percent of block 27, and no predictor gives that** (call 29, positive 27,
   nonequal 28, pointer 15, early return 39 but there is no return; 29 combined with 61 gives 39.0, which nothing natural
   spells). Not compiled.
6. **Result for work item 1:** the window "block 30 at 90 to 99" is reachable only with the device of point 2 and 3 (three
   inferred statements), and it is then not enough: it needs block 28 at 17 to 19 as well, for which no form was found. The
   other solution of the slot arithmetic with block 30 at 100 is block 74 at 430 to 439, which r74 closed (r1791 and r1792
   change places; `python build/r74w3_ev.py tr122 "{74:435}"`: 104 slots), and block 203 at 220 to 229 (106 slots in the
   model with block 74 at 478), which no estimate reaches: the capsule block needs 219.5 and the polygon blocks 58 to 59.5,
   more flow than the flag block has. **No natural cause for block 30 at 90 to 99 was found, and the evidence of 124 is
   that retail does not have it** unless block 28 is lower as well.

### Work item 2: the pointer form on the head of 122 (attempt 123)

- The only estimate in the joint window (block 74 at 470 to 479, block 164 at 101 to 103) is pointer against call, 69.83.
  Two tests without a flag, flags, and `PHI(info, 0)` do not give it; only the address of a local folds completely.
- The spelling that keeps `GetBody()` in r2 and the slots 136 to 144: `const b2Segment* crossed = &segment; if (TestPoint 1)
  { if (TestPoint 2) crossed = 0; } if (crossed) { trace(RayTrace<int>::event); b2Vec2 unusedStart; const b2XForm& xf = ...;
  b2Vec2 unused; ... }`, with no `trace` call at the head of the TestPoint arm. The empty call must stand in front of the
  first label (106 had it behind and got 486). 123 has all of it: 478, r2, the slots.
- What it costs against 122: the two small blocks of the first branch of the TestPoint arm are at 7 in place of 6 (6.51),
  2 neighbours; and early SRA gives `otherEnd$y` the version 284, below `otherStart$y_323` (122: 1790, above), which
  exchanges `mov r0, r9` / `mov r1, r8` in block 251, 2 chain lines. The free list of versions differs because the pointer
  form has no `!` temporaries (`D.4799 = !D.4798`) and has the PHI of `crossed`.
- The guard of 115 (`info &&` in front of `useMesh`) was not removed: it is one change, and the form is not better than 122
  without the slot of r1752.
- No natural reason for a pointer was found. r1752 weighs 87 in 123 (4 x 10 + 47) against the pair's 84: the slot is still
  wrong, and after work item 1 block 74 at 478 does not help alone.

### Work item 3: the block order that is left (model on 122's and 123's own graphs, `build/r74w3_ev.py`)

| Block | Has | Needs | Gain in the model | Cause looked for |
| --- | --- | --- | --- | --- |
| 16 (`else` of the Y bounds) | 25 | 23 or 24 with block 15 at 25 and block 14 at 50 | +2 (122: 277) | none: both edges of block 14 are 50 percent; block 14 at 48/49 gives 24/24 and loses one (274) |
| 252 | 7 | 8 | +3 on 122 (278; with block 16: 280), but -4 on 123 with block 160 at 12 | none |
| 160 (TestPoint arm, first branch) | 13 | 12 | +2 on 123 only | follows from the arm at 207 in the pointer form |
| 164 and 155 | 99 (122), 103 (123) | 101 to 103 | 0 on 122 | the pointer form gives it; no gain in neighbours |
| 93 (the trace behind block 16) | | | | moves with block 16 only |

The whole region in front of the call at 95.5 percent (blocks 13 to 30) would give block 16 at 24, but breaks five slots in
the model (block 17 at 95), so it was not compiled.

### Work item 4

Compiled one change at a time: 123, 124, 125 (table above). 122 stays the best form.

### Inferred statements of the new forms

123 adds one (the pointer `crossed` in place of the two-test condition; the `trace` call moves, the one at the head of the
TestPoint arm goes). 124 adds three (`if (&start || physics)`, `b2Vec2 unusedQuery`, `int count = 0` in place of the
initialised `const int count`), 125 three more. 124 and 125 are worse than 123 and are not saved as patches; their sources are
`build/r37/tr124.cpp` and `tr125.cpp` (not in the repository).

### Next steps

1. Do not lower block 30 alone. Any form that puts r1752 between the pair and r135 must be checked against the allocator's
   order of `world` (cost 8 x (tens of block 7 + tens of block 30)) and r695 (8 x (3 x tens of block 27 + 2 x tens of
   block 28)) before it is compiled; `build/r74w3_ev.py` only knows the slots.
2. The slot arithmetic has three solutions and all are closed in this form: block 30 at 9 tens (needs block 28 at 17 to 19),
   block 74 at 43 tens (r1791/r1792), block 203 at 22 tens (no estimate). What is not examined: a form in which r1752 has
   another number of references in block 30 (four now: the address of `segment` is used for `reversed` and the stores in
   front of the loop), or in which the pair r1184/r1188 or r135 has another one. That is a question about the statements,
   not about the frequencies.
3. The name order of block 251 in the pointer form (version of `otherEnd$y` against `otherStart$y`): `build/r74w3_names.py`
   shows the free list; one temporary more or less in front of the TestPoint tests moves it.

### Predictions and results, as written during the visit


### Prediction of attempt 123 (written before the compile)

**123: 122 with the TestPoint flag as a pointer** (`const b2Segment* crossed = &segment; if (TestPoint 1) { if (TestPoint 2)
crossed = 0; } if (crossed) { trace(RayTrace<int>::event); b2Vec2 unusedStart; xf; b2Vec2 unused; calls } else { TestPoint arm
without its first `trace` call }`). One change against 122 (the flag's form); it is 105 on the head of 122 with the two things
that 106 learned: `xf` keeps a block of its own (`b2Vec2 unused` stays, so the allocator's graph is that of 98 and `GetBody()`
needs the `moving` test at 2360, which 122 has), and the empty call stands in front of the first label, so the first block of
the segment part holds a call at the profile pass (69.83 percent) and the labelled block of `xf` keeps the estimate after the
call is inlined.
Calculated (`python build/r75w3_p.py 69.83 "{310:99}"`, linear model on 122's own graph): block 74 at 478 (r1752 weighs 87),
`useMesh` block 304, front-hit block 83, TestPoint arm 207 with its two range tests at 103, its head 99 (edge). Slot model: 105
of 106 (r1752 87 against the pair 84). Block order: 270 in the linear model, 273 if the small blocks of the TestPoint arm keep
their rounding (13, 13, 11, 13; the exact values are 13.02, 13.04, 11.08).
Prediction: `040t.profile` 69.8/30.2 at the pointer test; the block of the calls at 478 in `132t.final_cleanup` and in the
allocator; `GetBody()` in r2; 105 of 106 slots; 7 to 9 chain lines (the two lines of block 251 may come back as in 105 and
113); 270 to 275 neighbours; 7908 to 7924 bytes. If the block of the calls has 486, the empty first part was merged into the
kept copy and the label was lost (the case of 106).

Result of 123: 7908 bytes, 519 different lines, 105 of 106 slots, 273 neighbours, 9 chain lines. As predicted: the pointer test
has 69.8/30.2, the block of the calls 478 in every dump and in the allocator (r1752 weighs 87: `{30: (4, 100), 74: (1, 478)}`),
`GetBody()` in r2, the TestPoint arm 207 (range tests 103), the front-hit block 84, the `useMesh` block 305. The two lines of
block 251 are back (`mov r0, r9` / `mov r1, r8` exchanged, as in 105: `otherEnd$y_284` below `otherStart$y_323`), and the two
small blocks of the first branch of the TestPoint arm are at 7 (6.51), which costs the two neighbours.

### Prediction of attempt 124 (written before the compile)

**124: 123 with the `Query` call behind a folded test with two ways in:** `int count = 0; if (&start || physics) { b2Vec2
unusedQuery; count = world->Query(bounds, shapes, 100); }`. One change against 123; all of it is inferred (steering only).
Why this form (two toy files, `build/r75/toy2.cpp` and `toy3.cpp`, generic experiments and no forms of TestRay):
- a pointer guard round a block that holds a call has 69.83 percent, with a call on the other side 85: both outside 90 to 99;
- `a || b` with a known pointer first: the first test sends 69.83 percent into the guarded block (pointer against call), the
  second test 85 percent of the rest (pointer; the block is not guarded by the second test alone, so no call estimate):
  69.83 + 30.17 x 0.85 = 95.47. vrp1 folds the first test (`start` is read through in front of the loop), the second test is
  then unreachable and leaves no load. The second operand must not be a plain local, or the front end joins both tests into
  one `|` without a pointer estimate (toy 1: 29 percent);
- the test stands at the join behind `if (moving)`, whose block holds PHIs: after the fold the PHI block is merged with the
  guarded block and keeps 100 (toy 2). With a constructor label at the head of the guarded block they cannot be merged, the
  PHI block goes as a forwarder at `final_cleanup`, and the guarded block keeps 95 with the label block of `normal` merged
  behind it (toy 3: 95 in `132t.final_cleanup` and in the RTL).
Calculated (`python build/r74w3_ev.py tr123 "{30:95}"`, the model on 123's own graph): r1752 weighs 4 x 9 + 47 = 83, between
the pair (84) and r135 (82): 106 of 106 slots; the block order does not move.
Prediction: no test of `start` or `physics` in front of the call; `040t.profile` 95 at the block of the call; block 30 at 95
in the RTL with its preheader at 99; **106 of 106 slots**; the six chain lines of the offsets 96/100 go, so 3 chain lines are
left (the two of block 251 and the artefact of block 18) unless the names move again; 273 neighbours; 7908 bytes.

Result of 124: 7908 bytes, 542 different lines, 29 chain lines, 273 neighbours. The frequencies are as predicted (no test left,
block 30 at 95, its preheader at 99) and so is the order of the three slots: r1752 is at `[sp, #100]`, all 105 slots that the
form has are right. **But the form has one slot less: `world` (r416) lost its register.** Retail keeps `world` in fp and the
address of the capsule's end (r695, `[sp, #860]`, set in block 27 and used in blocks 27 and 28) in `[sp, #36]`; 124 has them
exchanged, and r8/r9/sl rotate through the head behind that. The allocator's numbers: `world` has two references, in block 7
(100) and in block 30, so its cost is 8 x (10 + 10) = 160 with block 30 at 100 and 8 x (10 + 9) = 152 with block 30 at 90 to
99; r695 costs 8 x (3 x 5 + 2 x 2) = 152 (three references in block 27 at 50, two in block 28 at 25). 160 against 152 keeps
`world` in a register (pushed with priority 9 against 8); 152 against 152 is a tie that `world` loses (priority 7 against 10).
**So the window "block 30 at 90 to 99" has a second condition that the slot model does not see: 3 x tens(27) + 2 x tens(28)
must be 18 or less, that is block 27 at 40 to 49 or block 28 below 20.** The model of the slots does not move with either
(`python build/r74w3_ev.py tr123 "{30:95,27:48,28:24,29:48}"`: 106 slots, 273 neighbours).

### Prediction of attempt 125 (written before the compile)

**125: 124 with the same folded test round the rest of the `moving` arm** (`if (&start || physics) { b2Vec2 unusedArm; const
b2Vec2 from ... capsule.radius = radius; }`, behind the switch). One change against 124, inferred (steering only). A fourth toy
(`build/r75/toy4.cpp`, function `f4`) has both guards: the arm at 48 (its inner block at 29 percent of that), the call at 95,
no test left. `f2` of the same toy shows that the guard of the arm alone leaves the block of the call at 100, and `f3` that one
guard round the arm's rest and the call does not work (`moving` is tested again; the join is at 98 and the blocks move).
Calculated: blocks 27 and 29 at 47.7 (48), block 28 at 23.9 (24), block 30 at 95. r695 costs 8 x (3 x 4 + 2 x 2) = 128, `world`
152: `world` keeps fp. Slot model 106 of 106, 273 neighbours.
Prediction: blocks 27/28/29/30 at 48/24/48/95 in the RTL; `world` in fp and r695 in `[sp, #36]`; **106 of 106 slots**; 3 chain
lines (the two of block 251 and the artefact of block 18); 273 neighbours; 7908 bytes. What can go wrong: other values of
blocks 27 to 29 (4 tens in place of 5) may change places in the allocator's order; the model only knows the slots.

Result of 125: 7912 bytes, 618 different lines, 90 chain lines, 273 neighbours, 105 slots (all right, one less than retail).
The frequencies are as predicted (blocks 27/28/29/30 at 49/24/49/95) and `world` has a register again (cost 152 against 128 of
r695; pushed with priority 10 against 9). Wrong in the result: `world` gets sl and r695 r9, and values of block 27 that had
registers at 5 tens lose them (`str r0, [sp, #36]` at the head of block 27, r8/r9/sl/fp rotate through blocks 7 to 31). The
warning of the prediction was the case: blocks 27 and 29 must stay at 5 tens.

## Update 2026-12-27 (r74-w3): the head is settled (a folded guard in the vehicle test), attempts 120 to 122

Total attempts: 122. Three of the six allowed attempts of this visit were used (120 to 122); for the other three no form was
left that the calculation supports. None matches. **New best form: attempt 122**
([LevelObjectTestRay-attempt122.patch](LevelObjectTestRay-attempt122.patch), a patch against `LevelObjectTestRay.cpp` like the
others): 7908 bytes, 519 different lines (115: 544), 105 of 106 slots (115: 104), 275 of 290 neighbours, 7 chain lines (115: 32).
Of the 7 chain lines one is the pool artefact of block 18 (r62: not a difference), so the insn chain differs from retail's in six
lines, all of them the offsets 96/100 of one pseudo (r1752, the address of `segment`). `GetBody()` is in r2 and r135 in slot 104.
It is 115 with a folded guard in the vehicle test of the loop head (121) and one at the head of an `else` arm of the TestPoint
arm (122). The unit and the configuration were never changed. One compile of 122 died with a Cygwin fork error
(`arm-eabi-gcc.exe.stackdump`, no object file) and was repeated unchanged; that is no attempt.

### Work item 1: the head (calculated, then 120 and 121)

Every `continue` of the head and what a folded test of a known pointer does there (`040t.profile` of 115; the `moving` test must
be at 2359.5 or more, block 203 at 209.5 or more, the polygon case below 59.5):

| Place | Known pointer there | Result |
| --- | --- | --- |
| `if (info && info->owner == this) continue;` (1262) | none in front of the first test | nothing to fold |
| vehicle comparison (376), 85 percent: `if (info->owner == getVehicle()) { if (info) continue; }` or `if (info && owner == vehicle)` | `info` (the flag's true side) | `continue` 320, factor 1.0068, `moving` test 2371, block 203 at 210.4, **polygon case 59.61, rounded 60**: r1281 costs 144, gets priority 9 and is pushed behind `moving` (`python build/r68/whatif2.py tr122 cost=r1281:144`): `GetBody()` not in r2. Refuted without a compile |
| vehicle comparison, 93.3 percent (the other side starts with a call) | `info` | `continue` 351, factor 1.00305, `moving` test 2361.9, block 203 at 209.6, polygon case 59.39: **121** |
| filter (3553) | `physics` is not read in front of it; a folded test in front of the group test gives a factor of 1.047, in front of the mask test 1.018 | too much (window 1.0021 to 1.0049) |
| sensor (`IsSensor() && info->owner`, 2355) | `info` is not known there (it may be null: retail reads `info->owner` without a test) | the condition is a flag at 50 percent whatever stands in it |
| a helper that tests its argument (`getOwner(info)` that returns 0 for a null `info`, compared with `getVehicle()`) | | the tested load rejoins in front of the comparison: the `continue` keeps 376. A bool helper (`info && info->owner == x`) is a flag: 50 percent |

So the vehicle comparison with the 93.3 percent guard is the only place, and the head factor is now fixed from both sides:
1.0021 (the `moving` test) to 1.0049 (the polygon case).

### Work item 2: helpers with a null test (calculated)

`info` is read at: the owner tests of the head, the sensor test, the heights (`info->low`, `info->high`, the four corners), the
mesh test of the segment part, the three places `if (info->owner) { box } else { low = info->low; high = info->high; }` (segment
part, TestPoint arm, moving arm), `IntersectRayCapping(..., info, ...)`, `slopedIsTop = info->low == kNoLow`.
- A helper for the owner (`info ? info->owner : 0`) in the mesh test tests `useMesh` first and `info` second, so the `useMesh`
  block keeps 364; 115 needs the test of `info` in front of `useMesh` (309). At the front-hit arm no owner is read.
- A helper for the heights with a null test (`if (info) { if (info->owner) ... else ... }`) would stand at the head of the box
  code of all three places; the first block of each falls to 85 percent (or all of the arm, if the helper returns early). The
  segment part's box code (182) and the moving arm's (1677) are right now, and the model loses slots with either at 85 percent.
- Inlined early, a helper leaves the same tests as the literal `info &&`; inlined late it is a call at the profile pass and
  moves the estimates of the arms (r67).
So no helper gives the tests of 115 and of this visit; they stay literal tests, each inferred on its own.

### What the three compiles showed

| Attempt | Change | Predicted | Result | Size | Different lines | Neighbours | Slots | Chain lines |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 115 | base | | | 7908 | 544 | 275 of 290 | 104 of 106 | 32 |
| 120 | 115 with `owner` and `vehicle` in locals and `if (info) { if (owner == vehicle) continue; } else trace(...)` | `continue` 351, `moving` test 2362, block 203 at 210, `GetBody()` in r2, r135 in slot 104, 105 slots, about 7 chain lines, 273 to 275 neighbours | frequencies, r2 and slots as predicted; not predicted: two lines in block 251 (operands of `otherStart$y + otherEnd$y` exchanged) and 12 bytes (blocks 294/295 moved) | 7920 | 547 | 273 | 105 | 9 |
| 121 | 115 with `if (info->owner == getVehicle()) { if (info) continue; trace(...); }` | the frequencies of 120, the names of 115, 7 chain lines, 273 neighbours, 7920 bytes | exactly that | 7920 | 547 | 273 | 105 | 7 |
| 122 | 121 with `if (info) { ... }` round the `if (high > position.Z)` of the TestPoint arm's second branch | 7908 bytes, 275 neighbours, 105 slots, 7 chain lines | exactly that | 7908 | 519 | 275 | 105 | 7 |

Sources and comparisons: `build/r37/tr120.cpp` to `tr122.cpp`, `.cmp`, `build/r62/cd_tr120.txt` to `cd_tr122.txt`. The dump
folders of 120 and 121 were deleted; `build/r37/tr122` and `build/r37/tr115` are kept.

### New compiler facts (each read in the dumps of an attempt)

- The front end makes a bool temporary for a single comparison that holds a call (`retval.N = a == f()`); forwprop1 puts the
  comparison back and the name is free when early SRA creates its scalars. A form without that temporary shifts the names of
  esra by one place (188 of 255 in 120), which exchanges operands of commutative operations further down
  (`python build/r74w3_names.py tr115 tr120`). A guard and a `trace` call take no name.
- A guard behind a comparison (`if (a == f()) { if (p) continue; trace(); }`) gives the same frequencies as the guard in front
  of it: the comparison keeps its estimate and the `continue` gets 93.3 percent of the comparison's true side.
- The trace order of bbro among blocks of equal frequency is decided by single units: blocks 294/295 move in front of block 16
  when one block of the TestPoint arm goes from 12 to 13.
- The post-loop block of `else if (polygon)` is 7.4999 in the profile pass (50 x 0.15 with the loop header normalised to 10000)
  and is rounded down; no head changes that (`python build/r74w3_real.py`, 100 values of the vehicle estimate).

### What is left after 122, and the windows on its own graph

`build/r74w3_ev.py` judges changed block frequencies on the graph of 122 itself: the slot model on 122's references (it gives 105,
as the object code has) and the bbro simulation (275). Blocks are those of the bbro graph (`python build/r74w3_lines.py tr122 lo hi
192r.dce` lists source lines; the numbers differ by one or two from `192r.dce` behind block 160).

1. **The last slot (r1752, six lines).** r1752 costs 4t + b (t tens of block 30, the block of the `Query` call, 100; b tens of
   block 74, 486), the pair 4c = 84, r135 61 + c = 82. Scan of both blocks: **all 106 slots only with block 30 at 90 to 99 and
   block 74 at 470 to 479.** Block 74 at 430 to 439 (the window of r71 and r73) gives 104 at best (r1791 and r1792 change
   places), so that window is closed.
   - Block 74 at 470 to 479 is 0.967 to 0.986 of its estimate: the pointer form of 102 with a label at the head (105: the
     TestSegment part at 69.83 percent of its arm) gives 478.3 on the head of 121. On 122's graph with the part at 69.83 and the
     TestPoint arm at 30.17 the model keeps 105 slots and has 106 with block 30 at 93; the neighbours stay at 275 if the two
     small blocks of the first branch of the TestPoint arm stay at 6 (they get 6.51, so 273).
   - Block 30 at 99 or less: nothing found. Its first tree block holds the `Query` call and the stores of `normal`; a guard
     round a call has 69.83 percent at most (7 tens), a guard in front of it 85 (8 tens), and no pointer is known there except
     `this` and the reference parameters. It is one unit of 100.
2. **Block order, 15 neighbours.** Single changes that help (`build/r74w3_scan122.txt`, `build/r74w3_scan2_122.txt`):
   - block 16 (the `else` arm of the Y bounds) at 23 or 24 while block 11 (the same arm for X) stays at 25: 277. Both are 25.0044
     in the profile; with both at 24 nothing changes. An estimate cannot tell the two arms apart, so this is the order of two
     equal keys in the heap and depends on what is in the heap then.
   - block 252 (`else if (polygon)` behind the loop) at 8 in place of 7: 278; with block 16: 280.
   - on top of both: block 164 (the first range test of the TestPoint arm's second branch) at 101 to 103 in place of 99: 283. The
     pointer form gives 103.3 there. Or block 241 (the join behind the loop) at 93 to 98, or block 318 at 9 or 10.
   - left then: the trace of block 93 (`if (position.Z + step.Z > high) continue;` of the front-hit arm). Ours lays 93, a copy of
     94 and 142 to 150 in front of 109; retail has 109 first, then 176 to 179, 142 to 150 and 93 last, without the copy.
   So the block order and the last slot point the same way: **the TestPoint flag at the pointer estimate (69.83 for the segment
   part, 30.17 for the TestPoint arm)**, which r67 and r68 left because of the head and the front-hit block; both are settled now
   (121, 114).

### Why no fourth compile

- The pointer form with a label on 122 (not compiled): calculated 105 slots (r1752 87, still above the pair), 273 neighbours and
  so about 7920 bytes; 105 exchanged the two operands of block 251 as well. It cannot be better than 122 before block 30 has a
  cause, and a second guard would be needed at the head of the first branch (93.3 percent: 12.15 and 6.07).
- Guards that only lower block 16 or block 30 have no statement that retail shows and no pointer that is tested elsewhere.

### Inferred statements of 122 (in addition to those of 115)

- `if (info->owner == static_cast<CharacterView*>(this)->getVehicle()) { if (info) continue; trace(RayTrace<int>::event); }`
  (121). The test of `info` and the `trace` call leave no code. Without the call the test gives 85 percent, which is refuted
  above.
- `if (info) { if (high > position.Z) fraction = 0.0f; else fraction = (high - position.Z) / step.Z; }` in the branch
  `step.Z <= 0` of the TestPoint arm (122). The test leaves no code. Only this branch has it: with the same guard in the
  first branch the model has 269 neighbours. Nothing in retail shows the asymmetry; it stands for 0.15 percent that the arm
  must lose (12.516 to below 12.5).

### Next steps

1. Find what puts block 30 (the `Query` block) at 99 or less. Then compile the pointer form of 105 on 122
   (`const b2Segment* crossed = &segment; if (TestPoint 1) { if (TestPoint 2) crossed = 0; } if (crossed) { b2Vec2 unusedStart; ...`,
   without the `trace` call at the head of the TestPoint arm), and check the names (block 251) with `build/r74w3_names.py`.
   With the pointer form the guard of 122 may be replaced: the TestPoint arm is then 4 percent higher and both branches need
   their small blocks at 6.
2. Block 252 at 8: the block is 50 x 0.15 behind the loop. Look for a form of `if (obstacle) ... else if (polygon)` or of the
   loop's exit that gives 7.5 or more (a second way out of the loop into the block behind it would do it, but retail's listing
   has none, r68).
3. The trace of block 93: the simulation has no single block that moves it. Look at the pairs of the front-hit arm (blocks 90
   to 95) and the back-hit arm (133 to 150) on the pointer form's frequencies.

### Tools of this visit (untracked, `build/`)

`r74w3_m1.py`, `r74w3_m2.py` (model of r69 on the graph of 88 with the head changed), `r74w3_real.py` (unrounded frequencies of
that model), `r74w3_names.py`, `r74w3_free.py` (names of early SRA), `r74w3_rev.py` (which block of 120 moves the order),
`r74w3_ord2.py`, `r74w3_o.py`, `r74w3_o2.py` (block order of a form with changed frequencies), `r74w3_ev.py` (slots and neighbours
on 122's own graph), `r74w3_scan.py`, `r74w3_scan2.py`, `r74w3_ptr.py` (the pointer form on 122's graph), `r74w3_lines.py`,
`r74w3_post.sh` (chain comparison, slots and order after `build/r37/trgo.sh`).

### The predictions as they were written before each compile (r74-w3)

### Prediction of attempt 120 (written before the compile)

**120: 115 with the vehicle `continue` of the loop head behind a folded guard, the call outside the condition:**
`if (info && isCharacter(this) && info->owner) { LevelObject* const owner = info->owner; LevelObject* const vehicle =
static_cast<CharacterView*>(this)->getVehicle(); if (info) { if (owner == vehicle) continue; } else trace(RayTrace<int>::event); }`.
One change against 115; the guard and the `trace` call are inferred (steering only). It is the 93.3 percent variant of next step 1
of r73, chosen over the 85 percent variant (`if (info && owner == vehicle) continue;`) by calculation:
- 85 percent: `continue` 320, factor behind the head 1.0068, `moving` test 2371, capsule block 210.9, but the polygon case
  59.2 x 1.0068 = 59.6, which rounds to 60 (6 tens: r1281 would cost 144 and r135 one more; r60 and r68 need it below 59.5, and the
  window of r60 for the pointer equality is 13.5 to 14.2 percent; 85 percent of 15 is 12.75).
- 93.3 percent: pointer equality 14.0, `continue` 351 (376), filter block 8287 (8262), `moving` test 2362 (window 2360 to 2366; cost of
  `moving` 1309 or more, priority 7), polygon case 59.4 (59), capsule block 209.5 x 1.00303 = 210.1 (21 tens, by a small margin),
  block 74 486.
Why the flag keeps 29 percent: the block of the flag's true side still holds the `getVehicle()` call. Why no flag at 50: no call
stands in a condition. `info` is read (`info->owner`) in the same block in front of the test, so vrp1 folds it; the `else` block
with the `trace` call is then unreachable.
Model (`python build/r74w3_m1.py "([(52,53,1664)],{})"`): 105 slots (102 for 115 in the model, 104 real), 272 of 274 neighbours
(two lost, as with the head of 97), only r1752 wrong (slot 96 for 100).
Prediction: no test of `info` and no call of `trace` in the code, 7908 bytes; `040t.profile`: `continue` block 351, `moving` test
2362; `moving` at priority 7 and r1281 (120) pushed in front of it: **`GetBody()` in r2**, the 17 lines of +0x632/+0x636/+0xdf8/+0xdfc
and blocks 213/215 go; r135 in slot 104, its 8 lines go; the 6 lines of slots 96/100 stay (r1752 88 against the pair 84):
105 of 106 slots, about 7 chain lines (115: 32), 273 to 275 neighbours. Not safe: the capsule block at 210.1 (if it stays at 209
r135 keeps slot 100 and 14 lines stay), and the two neighbours that the model loses.

### Prediction of attempt 121 (written before the compile, after 120 came out)

120 gave 7920 bytes, 105 of 106 slots (only r1752), 9 chain lines, 273 neighbours: `040t.profile` as calculated (`continue` 351,
`moving` test 2362, capsule block 210), `GetBody()` in r2 and r135 in slot 104 as predicted. Two things were not predicted:
- Two new chain lines in block 251 (`mov r0, r9` / `mov r1, r8` exchanged): the sum `otherStart$y + otherEnd$y` of the capsule
  code has its operands exchanged since `040t.profile`. Cause (`python build/r74w3_names.py tr115 tr120`): in 115 the front end
  makes a bool temporary for the comparison that holds the call (`retval.19_211`), forwprop1 puts the comparison back into the
  test and the name 211 is free when esra creates its scalars; in 120 the call is outside the condition, 211 is the live
  `vehicle_211`, esra finds one free name fewer (212 reused, 43 new against 213 and 42) and 188 of its 255 names move by one
  place, so `otherEnd$y` gets 283 (below `otherStart$y_324`) in place of a new name 1790.
- 12 bytes more: blocks 294/295 are laid in front of block 16 (273 neighbours, as the model said). Cause
  (`python build/r74w3_rev.py`): the head of the second `else` arm of the TestPoint arm (`if (high > position.Z)`, block 169 of
  the bbro graph) rises from 12 to 13 (12.478 to 12.516 unrounded, `python build/r74w3_real.py`). With that one block at 12 or
  less the order is 115's again (`python build/r74w3_ord2.py tr120 "{169:12}"`: 275).

**121: 115 with the same guard written behind the comparison, the call left inside the condition:**
`if (info->owner == static_cast<CharacterView*>(this)->getVehicle()) { if (info) continue; trace(RayTrace<int>::event); }`.
One change against 115 (a respelling of 120); the guard and the `trace` call are inferred (steering only).
Calculated: the block of the flag's true side holds the call (29 percent), the comparison keeps 15 percent (376), the guard block
has 93.3 percent for the `continue` (351) and 6.7 for the block of the `trace` call, which joins the filter block: 8287, as in 120.
`info->owner` is read in front, so vrp1 folds the guard; the guard block is then an empty forwarder to the `continue`.
The bool temporary of the comparison exists again, so esra finds the free names of 115.
Prediction: the frequencies of 120 in `040t.profile` (351, 8287, 2362); `otherStart$y_323 + otherEnd$y_1790` as in 115; the code of
120 without the two lines of block 251: 7 chain lines (the six of slots 96/100 and the literal load of block 18), 105 slots,
273 neighbours and 7920 bytes (the block order is not touched by this change). If names move again, the `trace` call or the
guard block changes the PHI names of the front end.

### Prediction of attempt 122 (written before the compile, after 121 came out as predicted)

121 gave exactly what was written: the frequencies of 120, the names of 115, 7 chain lines (6 of slots 96/100 and the pool
artefact of block 18), 105 slots, 273 neighbours, 7920 bytes.

The 12 bytes are one block: the head of the `else` arm of the second branch of the TestPoint arm (`if (high > position.Z)`,
block 169 of the bbro graph; 12.478 in 115, 12.516 with the head of 121). Simulated on the graph of 120
(`python build/r74w3_ord2.py tr120 ...`): 169 at 12, 11 or 10 gives 275 neighbours, with its two small blocks at 6 or 5; the twin
of the first branch (block 160) must stay at 12 or 13 with its small blocks at 6 (160 at 11: 269). The head alone cannot give
both: the capsule block needs a factor of 1.0025 or more (209.5) and this block needs less than 1.0018 (12.5).

**122: 121 with a folded guard round the `if` at the head of that arm:**
`} else { if (info) { if (high > position.Z) fraction = 0.0f; else fraction = (high - position.Z) / step.Z; }
normal = Vector3(0.0f, 0.0f, 1.0f); }` in the branch `step.Z <= 0` of the TestPoint arm only. One change against 121; the guard
is inferred (steering only; nothing in retail shows why only this branch has it).
Calculated: the guard is a pointer test with no call on either side, 85 percent: the block of `high > position.Z` gets 10.64
(11), its two arms 5.3 (5), the block of `normal` behind the join keeps 12.516 (13). `info` was read in front (`info->low`), so
vrp1 folds the guard. No pseudo changes its tens (13 and 11 are one ten; 6 and 5 count as one unit).
Prediction: no test of `info` in the code; 7908 bytes; 275 of 290 neighbours (the order of 115); 105 of 106 slots; 7 chain lines
(the six of slots 96/100 and the artefact). If the size stays at 7920 the folded guard block keeps the arm's frequency (the
block of `high > position.Z` is then not the first block of the RTL block).

Result of 122: exactly as predicted (7908 bytes, 519 different lines, 275 neighbours, 105 slots, 7 chain lines; the tree dump
has the block at 11 and its arms at 5 in `132t.final_cleanup`). The first run of the compiler died with a Cygwin fork error and was repeated unchanged.

## Update 2026-12-27 (r73-w2): what lowers the first block of an arm (a test folded after the profile pass), attempts 114 to 119

Total attempts: 119. All six allowed attempts of this visit were used (114 to 119). None matches. **New best form: attempt 115**
([LevelObjectTestRay-attempt115.patch](LevelObjectTestRay-attempt115.patch), a patch against `LevelObjectTestRay.cpp` like the
others): 7908 bytes, 544 different lines (98: 560), 104 of 106 slots (98: 101), 32 chain lines (98: 48). It is 98 with two tests
of `info` that the compiler folds (114 and 115 below). 97 stays the diagnostic for the head. The unit and the configuration were
never changed. One generic compiler experiment was compiled besides the six attempts (`build/r73/toy/t1.cpp`, a toy file, not a
form of TestRay; through `tools/locked.py`).

### The rule (work items 1 and 2)

The four blocks of the task (74, 81, 83, 89 of 98) and every other block of that kind (97, 106, 133, 139, 145, 149) start with a
tree block that is not headed by a label and have a label block merged behind it (`python build/r73/map.py tr98` lists the chains of
`132t.final_cleanup` with the RTL block they become). Block 203 and the circle case start with the label and are right.

1. **The "constructor label" is the label at the end of every constructor.** On ARM EABI a constructor returns `this`, so the
   front end ends its body with `<D.n>: return this` (`004t.gimple`: `vector3d(T, T, T)`: the stores, `<D.6040>:`,
   `D.6041 = this; return`). The label is not artificial for the block merger, so an inlined constructor always ends a tree block.
   An arm whose first statement is a constructor call is: [arguments and stores of the constructor] then `<L>:` [the rest].
2. **The RTL block takes the frequency of its first tree block** (known since r67). So a constructor at the head of an arm makes
   the first block of the arm the only thing that decides the RTL block.
3. **New: a test at the head of an arm that is folded after the profile pass lowers exactly that first block.** The profile pass
   (040) gives the guarded statements the true side of the test. `vrp1` (064) folds the test when its operand was dereferenced in
   front (`info` after `info->low`), the empty test block is removed as a forwarder, and no pass recomputes a frequency. The guarded
   statements then stand at the head with p times the estimate, the label block of point 1 and the join behind are merged into
   them, and every block further down keeps the estimate of the profile pass. This is the pattern "head lower than its successors".
   Toy: arm estimate 2331, guarded head 1981 (85 percent), the two blocks behind it 1165 each (half of 2331).
   Factors: 85 percent (pointer), 93.3 (pointer, the other side starts with a call), 69.83 (pointer, the guarded side holds a call).
   If the test stands in front of a condition (`info && useMesh && ...`) the first tested block falls and the flag block behind
   the condition keeps its estimate (115).
4. Two limits, both measured: (a) blocks that are estimated *from* the guarded block fall with it (116); (b) a guarded block whose
   statements are all available in front of it becomes empty and is removed, and the head keeps its estimate (117).
5. Not the cause (checked in the dumps of 98): expand (sub-blocks keep the frequency), any RTL pass up to `178r.ira`, rounding in
   late inlining (the callee's blocks are scaled exactly), the loop exit estimate (91 percent gives 442, one ten too many, and a
   second exit changes the count of exits), a small arm in front (retail's listing at 0x2a056e to 0x2a06b6 and 0x2a07d4 to
   0x2a089e has no test in front of any of the four blocks).

Why the tests are plausible source and not only a device: the loop head tests `info` twice for real (`if (info && info->owner ==
this)`, `if (info && isCharacter(this) && info->owner)`; retail has both tests). An author who writes `info &&` there writes it
further down too, where the compiler removes it. Still inferred: nothing in retail's bytes shows them.

### The windows of the four blocks, and what the rule reaches

| Block (98) | Tree blocks | Head statement | Estimate | Wanted | Reached by the rule |
| --- | --- | --- | --- | --- | --- |
| 89 front-hit arm | 107, 108 | `normal = Vector3(frontNormal.x, frontNormal.y, 0.0f)` | 91 | 80 to 89 | 85 (93.3 percent): **114, as predicted** |
| 76 `useMesh` test (first block of the `frontHit \|\| backHit` arm) | 90 | `if (useMesh ...)` | 364 | below 360 | 309 (85 percent): **115, as predicted** |
| 81 mesh-data arm | 95 to 98 | `line3d line(position, position + step)` | 155 | 130 to 149, only together with 74 | 132 (85 percent); not compiled, see below |
| 83 mesh hit | 100, 101 | `(point - position).getLength()` | 45 | 30 to 39, only together with 74 | 38 (85 percent); not compiled |
| 74 `TestSegment` calls | 87, 88 | `b2Vec2 unusedStart` (inferred) | 485 | 430 to 439 with block 203 at 210 to 219 | **no**: 0.883 to 0.905 is none of the factors |

Block 76 was not in the task's list: it came out of this visit's scan (`build/r73/scan1.py`, one block scaled at a time). `useMesh`
(r483) has one reference in block 2 and one in block 76, cost 4 + 36 = 40, a tie with r1189 and r1747; retail needs it below 40.

Blocks 81 and 83 alone make things worse on the natural head (model: 100 slots against 102 for 115, r1792 and `minBottom`
exchanged); they only help together with block 74 at 43 tens. So they were not compiled.

### What is left after 115, in whole numbers

32 chain lines: 14 that differ only in the offsets 96/100/104, 17 of `GetBody()` in r1 instead of r2 (+0x632, +0x636, +0xdf8,
+0xdfc and 13 in blocks 213/215), one in block 18 (a literal load).

- Slots 96/100/104 (retail: the pair r1184/r1188, r1752, r135). With c = tens of block 203 (209 now, 20 tens) and b = tens of
  block 74 and t = tens of block 30: pair 4c, r135 61 + c, r1752 4t + b. Retail needs 4c > 4t + b > 61 + c (ties go the wrong
  way, model). With c = 20 this has no solution for any factor of the rule on blocks 7, 17, 18, 30, 74 and 209
  (`build/r73/scan2.py`, `scan3.py`: best 103 slots in the model against 102). **Block 203 must reach 210**: then b = 43 (t = 10),
  or with 220 to 229 b = 44 to 47 (the 93.3 percent test at the head of block 74 gives 452) or t = 9 with b = 48.
- `GetBody()`: `moving` (r490) costs 1304, priority 6; from 1309 on it has priority 7 and r1281 (cost 120, priority 7) is pushed in
  front of it (`python build/r68/whatif2.py tr115 cost=r490:1310`). That is the `moving` test at 2360 or more (2355 now).
  Lowering r1281 instead does not work: 118 put it at 96 with nothing else changed and `GetBody()` took r3.

Both are the head factor (the `moving` test and everything behind it 0.24 percent or more above the estimate). The rule lowers
blocks; it raises what is behind only when the folded test takes flow away from a `continue` in the loop head.

### Does the same cause move the head? (work item 2)

Calculated from `040t.profile` of 115. Behind the filter everything rises when one of the `continue` statements of the head loses
flow. The four are: owner is this object 1262, owner is the character's vehicle 376, the category filter 3553, the sensor 2355.
A folded pointer test takes 15 percent (or 6.7 or 30.2). Only the vehicle `continue` is small enough: 376 less 15 percent gives
the filter block 8318, the `moving` test 2371, block 203 210.9. Model (`python build/r73/p8.py "([(52,53,1516)],{})"`, the
comparison at 85 percent of 17.84): 105 slots, 272 neighbours, only r1752 and the pair exchanged, as with the head of 97.
`info` should be foldable there (`info->owner` is read in the same block; not yet seen in a dump). **So yes on paper; the one compile of it (119) was written
wrongly and does not decide it**, see below and next step 1.

### Attempts

| Attempt | Change | Predicted | Result | Size | Different lines of 3410 | Neighbours | Slots | Chain lines |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 98 | base | | | 7908 | 560 | 275 of 290 | 101 of 106 | 48 |
| 114 | 98 with `if (info) normal = ...; else trace(...)` at the head of the front-hit arm | block 89 at 85, the six lines at +0xc20 go, 42 chain lines | block 89 at 85, the six lines gone; four more lines gone that were not predicted (r9/fp in the edge search, blocks 256/259) | 7908 | 550 | 275 of 290 | 101 of 106 | 38 |
| 115 | 114 with `info &&` in front of `useMesh` | block 76 at 309, slots 136/140/144 right, 104 slots, 32 chain lines | exactly that | 7908 | 544 | 275 of 290 | 104 of 106 | 32 |
| 116 | 115 with `info &&` in front of the polygon's `TestSegment` | head 41, r1281 in front of `moving`, `GetBody()` in r2, about 16 chain lines; not safe: the small blocks | head 41 and the push order as predicted; **wrong**: the blocks behind fell to 21, the code of the case changed, `GetBody()` in r3 | 7880 | 819 | 265 of 288 | 98 of 104 | 125 |
| 117 | 115 with the body pointer of the polygon case loaded under a folded test with a `trace` call (diagnostic) | head alone at 41, `GetBody()` in r2; or nothing if the load moves | nothing: the guarded block held only a copy and was removed, head 59; four chain lines more than 115 (cause not looked at) | 7908 | 544 | 275 of 290 | 104 of 106 | 36 |
| 118 | as 117 with the address `&GetBody()->xf` as the guarded statement (diagnostic) | head alone at 41, r1281 at 96 in front of `moving`, `GetBody()` in r2, about 16 chain lines | head 41, blocks behind 30 and 15, r1281 at 96 in front of `moving`, all as predicted; **wrong**: `GetBody()` in r3 (pushed 38 places too early) | 7908 | 545 | 275 of 290 | 104 of 106 | 38 |
| 119 | 115 with `&& info` behind the vehicle comparison of the loop head | `moving` test 2371, block 203 at 210.9, `GetBody()` in r2, 105 slots, about 8 chain lines | **wrong, my error**: the condition now holds a call (`getVehicle()`) joined by `&&`, so the front end stores it in a flag (the fact of attempt 110) and the `continue` gets 50 percent: 1252 instead of 320. `moving` test 2105, block 203 at 187 | 7892 | 895 | 245 of 288 | 90 of 104 | 197 |

Sources and comparisons: `build/r37/tr114.cpp` to `tr119.cpp`, `.cmp`, `build/r62/cd_tr114.txt` to `cd_tr119.txt`. The dump folders
of 114 and 116 to 119 were deleted; `build/r37/tr115` is kept.

### Inferred statements of 115 (in addition to those of 98)

- `if (info) normal = Vector3(frontNormal.x, frontNormal.y, 0.0f); else trace(RayTrace<int>::event);` (114). The test and the
  `trace` call leave no code. Without the call the test gives 85 percent (77, outside the window of 80 to 89).
- `if (info && useMesh && info->owner && GameObjectManager::isVehicle(info->owner))` (115). The test leaves no code.

### Next steps

1. **Compile the vehicle `continue` with the call outside the condition** (the form 119 should have been):
   `LevelObject* const owner = info->owner; LevelObject* const vehicle = static_cast<CharacterView*>(this)->getVehicle();
   if (info && owner == vehicle) continue;` inside `if (info && isCharacter(this) && info->owner) { ... }`. No call in the
   condition, so no flag; the block of the flag's true side still holds the call (29 percent stays); the comparison keeps the
   pointer estimate. Check in `040t.profile` first: the `continue` block must have 320 (376 in 115) and the `moving` test 2371.
   Prediction as written for 119. If 2371 is too much for the block order, the 93.3 percent form gives 2362
   (`if (info) { if (owner == vehicle) continue; } else trace(RayTrace<int>::event);`).
2. With block 203 at 210: block 74 must have 43 tens and nothing of the rule gives 0.9. With the head of step 1 block 203 has
   210.9; a head that gives 220 to 229 (factor 1.05) would let the 93.3 percent test at the head of block 74 (452) or at the head
   of block 30 finish the slots. Calculate both against the block order before compiling.
3. Blocks 81 and 83 (85 percent each: a test of `info` at the head of the mesh-data arm and in front of the hit point) only when
   block 74 is at 43 tens.
4. A test must not be joined by `&&` to a condition that holds a call (flag, 50 percent), and must not guard a block that other
   blocks are estimated from unless those may fall too.

### Tools of this visit (untracked, `build/r73/`)

`map.py` (tree chains of `132t.final_cleanup` and their labels), `refs.py` (pseudo references of an RTL block in `164r.dce`),
`p1.py` to `p8.py` (model runs; `p6.py "(head, {block: frequency})"` and `p8.py "([(a, b, probability)], {block: frequency})"`
are the two that matter), `scan1.py` to `scan3.py` with their `.txt` results, `toy/t1.cpp`.

### The predictions as they were written before each compile

### Prediction of attempt 114 (written before the compile)

**114: 98 with a folded pointer guard round the first statement of the front-hit arm:**
`if (frontHit) { if (info) normal = Vector3(frontNormal.x, frontNormal.y, 0.0f); else trace(RayTrace<int>::event); const float entry = ...`.
One change against 98. Both the guard and the `trace` call in its dead arm are inferred (steering only, not a source claim).
Reason: the rule found in this visit with a toy file (`build/r73/toy/t1.cpp`, not a form of TestRay): a test at the very start of an
arm that `vrp1` folds leaves an empty block, which is removed as a forwarder; the guarded statements then lead the arm with the
frequency of the guard's true side, the join behind them is merged into them, and every block further down keeps its estimate.
At the profile pass `info != 0` has the pointer estimate against a block that starts with a call: 93.3 percent.
Calculated: tree blocks 107 and 108 of 98 (`132t.final_cleanup`; RTL block 89) fall from 91 to 85; blocks 109 and 118 behind them
keep 45; nothing else changes. Model (`python build/r73/p6.py "(0,{89:85})"`): 99 slots and 274 neighbours, the model's numbers for 98.
Prediction: no test of `info` and no call in the code; 7908 bytes; `entry` (r942) costs 160 and the temporaries r340/r342 192 as in
102 and 106, so the six lines of block 89 at +0xc20 go and nothing else moves: 42 chain lines (98: 48), 101 slots, 275 neighbours.
`GetBody()` stays in r1 (r68: with r340 at 192 `entry` keeps priority 7). If the six lines stay, the front-hit window of r68 is
wrong; if other lines move, the guard is not neutral for the SSA names.

### Prediction of attempt 115 (written before the compile, after 114 came out)

**115: 114 with `info &&` in front of the mesh test:**
`if (info && useMesh && info->owner && GameObjectManager::isVehicle(info->owner))`. One change against 114; the test of `info` is
inferred (steering only).
Reason: in 98 and 114 `useMesh` (r483: one reference in block 2, one in block 76) costs 4 + 36 = 40 and ties with r1189 and r1747
(40 each), which is the three wrong slots 136/140/144; retail needs `useMesh` below them, that is block 76 (the `useMesh` test, the
first block of the `frontHit || backHit` arm, 364) below 360. The folded guard is the only thing found that lowers a first block.
Calculated from `040t.profile` of 114: the guard block takes 364; the `useMesh` test behind it 85 percent, 309; the `owner` test 155
(182), the `isVehicle` call 108 (127). The flag block behind the condition (107 of the profile dump) keeps 364, so the mesh arm
(182, 155, 45) and the box code (182) keep their numbers; only the threaded copy of the head of the mesh arm falls from 64 to 54.
Model (`python build/r73/p6.py "(0,{76:309,77:155,78:108,79:54})"`): 102 slots (99 for 98 and 114), `useMesh`, r1189 and r1747
right; left wrong r1752/r135 (slots 96/100/104) and `circleRadius`/r1750.
Prediction: no test of `info` in the code, 7908 bytes; slots 136/140/144 right, 104 of 106 slots (114: 101); the six chain lines
that only differ in those offsets (blocks 2, 17, 76 and three in 204) go: 32 chain lines (114: 38); 275 neighbours or more.
If `useMesh` stays at 40 the folded guard does not act on a block that holds only a test; if the mesh arm moves, the flag block
does not keep its estimate.

### Prediction of attempt 116 (written before the compile, after 115 came out as predicted)

**116: 115 with `info &&` in front of the polygon's `TestSegment` in the moving arm:**
`case 1: { if (info && shapes[i]->TestSegment(shapes[i]->GetBody()->xf, &fraction, &frontNormal, segment, 1.0f)) {`.
One change against 115; the test of `info` is inferred (steering only).
Reason: `GetBody()` in r1 or r2 (+0x632, +0x636, +0xdf8, +0xdfc and the 12 lines of blocks 213/215) is decided by the push order
of `&body->xf` (r1281: three references in block 218, the head of the polygon case, 59, cost 120, priority 7) and `moving`
(r490, cost 1304, priority 6; priority 7 from 1309 on, which needs the `moving` test at 2360 or more). Until now only the head
factor was known to turn the order. The replay (`python build/r68/whatif2.py tr115 cost=r1281:96`) turns it from the other side:
with r1281 below 119 it is pushed in front of `moving` (priority 5 at 96).
Calculated: the guard is a pointer test whose true side starts with a call: 69.83 percent. The call block is the head once the
guard is folded: block 218 at 41 (4 tens), r1281 at 3 x 4 x 8 = 96. The blocks behind the call are estimated from the call block,
so they fall too: 30 to 21, 15 to 10 (10 is still a hot block; attempt 110 lost the code of this case at 9).
Model: slots unchanged (102 in the model, r1752/r135 left); block order 271 of 274 neighbours when the followers are set to 21 and
10, 274 with the head alone.
Prediction: no test of `info` in the code; r1281 pushed in front of `moving`; **`GetBody()` in r2**, the 4 lines at +0x632/+0x636/
+0xdf8/+0xdfc and the 12 lines of blocks 213/215 go: about 16 chain lines left (115: 32), 104 slots. Not safe: the order of the
small blocks of the polygon case (up to 3 neighbours fewer, which would cost bytes or lines there), and r1281 is pushed 38 places
earlier than in the replay with the head factor, which may change its register.
If `GetBody()` stays in r1 the replay does not carry over to a changed polygon case.

### Prediction of attempt 117 (written before the compile, after 116 failed; diagnostic)

116 gave 7880 bytes: the head had 41 and r1281 was pushed in front of `moving` as predicted, but the blocks behind the call fell
with it (30 to 21) and the code of the polygon case changed (`GetBody()` in r3, as in 110). So the blocks behind the call must keep
their estimate and only the head may fall.

**117 (diagnostic, not a source form): 115 with the body pointer of the polygon case loaded under a folded guard that holds a
`trace` call:** `case 1: { b2Body* polygonBody; if (info) { trace(RayTrace<int>::event); polygonBody = shapes[i]->GetBody(); }
if (shapes[i]->TestSegment(polygonBody->xf, &fraction, &frontNormal, segment, 1.0f)) {`. One change against 115; all of it inferred.
It decides one question: does the head of the polygon case alone at 4 tens give retail's register for `GetBody()`?
Calculated: guard true side 69.83 percent (pointer test against a block that starts with a call); the load stays in the guarded
block (the block of the call post-dominates it, so the sink pass leaves it), the block of the `TestSegment` call is merged behind
it and takes 41; the blocks behind keep 30 and 15.
Prediction: 7908 bytes, block 218 at 41, r1281 at 96 in front of `moving`, **`GetBody()` in r2**, the 4 lines at +0x632/+0x636/
+0xdf8/+0xdfc and the 12 lines of blocks 213/215 go, 104 slots, about 16 chain lines (115: 32), all of them the three slots
96/100/104 and the line of block 18. If the load is moved out of the guarded block the head keeps 59 and nothing changes against
115 (then the form says nothing).

### Prediction of attempt 118 (written before the compile, after 117 said nothing; diagnostic)

117 gave 7908 bytes and 36 chain lines with the head of the polygon case still at 59: `GetBody()` of the guarded statement was
already loaded in front (`063t.mergephi2` of `tr117`: the guarded block holds only the copy `polygonBody = D.7615`), the copy was
propagated, the empty block removed, and the block of the call kept its own 59. The guarded block needs a statement that stays.

**118 (diagnostic, not a source form): as 117, but the guarded statement is the address that retail computes there:**
`const b2XForm* polygonXf; if (info) { trace(RayTrace<int>::event); polygonXf = &shapes[i]->GetBody()->xf; }
if (shapes[i]->TestSegment(*polygonXf, &fraction, &frontNormal, segment, 1.0f)) {`. One change against 115; all of it inferred.
Calculated: the address statement (`&D.7615->xf`, the definition of r1281) is not a copy and stays in the guarded block at 41; the
block of the call is merged behind it; the blocks behind keep 30 and 15.
Prediction: as written for 117: 7908 bytes, block 218 at 41, r1281 at 96 in front of `moving`, **`GetBody()` in r2**, the 16 lines
of +0x632/+0x636/+0xdf8/+0xdfc and blocks 213/215 go, 104 slots, about 16 chain lines. If the head keeps 59 again, a folded guard
cannot lower a block whose statements are all available in front of it.

### Prediction of attempt 119 (written before the compile, after 118; the sixth and last compile of this visit)

118 gave 7908 bytes, the head of the polygon case alone at 41 and r1281 at 96 in front of `moving` as predicted, but `GetBody()`
came out in r3, not r2: at priority 5 r1281 is pushed 38 places too early. So r1281 must keep 120 and `moving` must reach priority 7
(cost 1309 or more on the graph of 115): the head factor is needed for the register, and the polygon case cannot replace it.

**119: 115 with `&& info` behind the comparison of the owner with the character's vehicle in the loop head:**
`if (info->owner == static_cast<CharacterView*>(this)->getVehicle() && info) continue;`. One change against 115; the test of
`info` is inferred (steering only). It is the same kind of statement as in 114 and 115, at the one place of the head where a folded
test of `info` is possible (`info->owner` is read in the block in front) and where the flow it takes away is small enough.
Calculated from `040t.profile` of 115: the vehicle `continue` has 376 of 8638 (29 percent for the flag, 15 percent for the pointer
comparison). With the test of `info` behind the comparison 85 percent of that: 320. Everything behind gets the 56: the filter block
8318 (8262), the `moving` test 2371 (2355; cost 1320, priority 7 from 1309 on), the capsule block behind the shape loop 210.9
(209.5), block 74 488. The factor is 1.0068 (97: 1.0024, 104: 1.0044).
Model (`python build/r73/p8.py "([(52,53,1516)],{})"`): 105 slots, only r1752 wrong (it changes places with the pair r1184/r1188),
272 of 274 neighbours (as with the head of 97).
Prediction: no test of `info` in the code; `moving` at priority 7 with r1281 (120) pushed in front of it: **`GetBody()` in r2**, the
16 lines of +0x632/+0x636/+0xdf8/+0xdfc and blocks 213/215 go; r135 in slot 104, its 8 lines go, the 6 lines of slots 96/100 stay:
105 of 106 slots, about 8 chain lines (115: 32). Not safe: the factor is larger than the window written down in r67 to r71
(1.0024 to 1.0046), so a block may cross a border of tens or of the block order (the model loses 2 neighbours); then bytes or
lines appear elsewhere.

## Update 2026-12-27 (r71-w3): the rule of the kept copy, every spelling of the two TestPoint tests calculated, attempt 113

Total attempts: 113. One of the six allowed attempts was used (113); for the other five no form was left that the calculation
supports. None matches. **98 stays the natural base (97 the diagnostic, 108 the form with all slots); nothing new is saved as a
patch.** 98 was rebuilt unchanged with all dumps and `-fdump-tree-vrp1-details-blocks -fdump-tree-dom1-details-blocks` (same
object file, md5 37babb61...; no attempt; its dumps are still in `build/r37/tr98`). The unit and the configuration were never
changed. Scripts of this visit (untracked): `build/r71l.py` (blocks of one tree dump with predecessors and frequencies),
`build/r71e.py` (the table of work item 2), `build/r71a.py` to `r71d.py`, `r71f.py`, `r71g.py` (model scans). Source and
comparison of 113: `build/r37/tr113.cpp`, `.cmp`, `build/r62/cd_tr113.txt`; its dump folder was deleted.

**Result in one sentence: no spelling of the two `TestPoint` tests can put the block of the `TestSegment` calls at 430 to 439;
the coordinator's sum (first test without estimate, second at 28) is refuted by the block order, which needs the first test at
its call estimate.**

### Work item 1: which copy of the flag's test is kept (dumps of 98, then confirmed by attempt 113)

`thread_block` of GCC 4.4 (`tree-ssa-threadupdate.c`), as the dumps show it for the three flags of 98 that `vrp1` threads
completely (the TestPoint flag, the mesh flag of the segment part, the vehicle flag of the moving arm):

1. Every incoming edge is put into the group of its target. When all incoming edges are threaded, the test block itself is
   kept for the group of **predecessor 0**; every other group gets a duplicate.
2. The kept block gets the frequency of one edge: the edges of a group are handled in reverse order, each one overwrites the
   frequency, so the last one, predecessor 0 itself, stays. **Kept copy = frequency of the edge of predecessor 0.** The other
   edges of its group are redirected to it and add nothing.
3. A duplicate starts at 0 and adds each of its edges. **Duplicate = sum of the edges of its group.**
4. A copy that is followed by an unlabelled block with no other predecessor is merged with it and gives it its frequency; a
   block that starts with a label keeps the estimate of the profile pass, and so does every block further down.
5. The order of the predecessors of the PHI block follows from how the front end writes the flag and from the removal of
   forwarders: `remove_forwarder_block` appends the redirected edges to the list and the removed edge is taken out with an
   unordered remove (the last entry moves into its place).

What the dumps of 98 show (`python build/r71l.py tr98 063t.mergephi2 91 97`, `064t.vrp1`, `075t.dom1 76 84`):

| Flag of 98 | Predecessors of the test block, in order | Kept copy | Duplicate |
| --- | --- | --- | --- |
| TestPoint (`!a \|\| !b`) | failed second test 99, empty block (both inside) 99, failed first test 485 | segment part: 99 (edge 0); the label of `unusedStart` keeps the head at the estimate 485 | TestPoint arm: 99, merged with the arm's head (`final_cleanup` block 356 is 99; the blocks behind it keep 198, 138, 60) |
| mesh (`useMesh && owner && isVehicle`) | `isVehicle` true 64, owner null 55, `useMesh` false 182, `isVehicle` false 64 | mesh arm: 64 (block 93; the block behind the `collisionMeshData` test keeps 155) | the other arm: 246 = 64 + 182 (block 357); the null-owner edge is threaded further |
| vehicle (`GetBody() && owner && isVehicle`) | `isVehicle` true 124, owner null, body null, `isVehicle` false | capsule arm: 124 (block 216; block 203 behind the shape loop keeps 209) | the other arm |

So in 98 the kept copy of the TestPoint flag is the segment part's, with both failed edges, but its frequency is that of the
failed **second** test (99), not 485; the head has 485 only because the label of `unusedStart` keeps the estimate. The note of
r67 (485 in 102) is the same rule: there the nested form puts the failed first test at predecessor 0.

Predecessor orders by spelling (derived from rule 5; the first two are seen in the dumps of this visit, the third agrees with
what r67 read in 100 and 101, the fourth is derived only):

| Spelling | Predecessors | Head of the segment part without a label |
| --- | --- | --- |
| `if (!a \|\| !b)` (a flag of the front end; the block of `flag = 1` goes first and its two edges are appended) | failed second, both inside, failed first | kept, edge 0: 0.29 A x f2 (99) |
| nested `if (a) { if (b) x = ...; }` with a bool or a pointer (102, 113) | failed first, failed second, both inside | kept, edge 0: 0.71 A (485) |
| `if (a && b)` with the TestPoint arm first, `bool x = a && b; if (!x)`, pointer set under `&&` (100, 101) | both inside, one forwarder for both failed ways (it cannot go: the second test already has an edge) | duplicate, both edges: 0.71 A + 0.29 A x f2 (584) |
| `if (!a) x = false; else if (!b) x = false;` (not compiled) | failed first, both inside, failed second | kept, edge 0: 0.71 A (485) |

A is the arm of the shapes that do not move (683; 686 with the head of 97), f2 the share of the failed second test (50 percent).
**Only the `&&` forms keep both edges in the copy's frequency**, and they give more than the estimate, not less.

### Work item 2: every spelling calculated (`python build/r71e.py`; model of `build/r69/forms.py` with the rule above)

Columns: `moving` test, arm, blocks 74, 81, 83, the front-hit block 89, block 203, the polygon case and the block behind its
`TestSegment`; slots of 106 and neighbours in the model (98 itself: 99 and 274 in the model, 101 and 275 real).

| Head | Spelling | M | Arm | 74 | 81 | 83 | 89 | 203 | Polygon | Slots | Neighbours |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 90 | 98 (`!a \|\| !b`, label, estimate 71) | 2355 | 683 | 485 | 155 | 45 | 91 | 209 | 59 / 30 | 99 | 274 |
| 90 | `!a \|\| !b`, no label (kept, second test) | 2355 | 683 | 99 | 155 | 45 | 91 | 209 | 59 / 30 | 84 | 274 |
| 90 | nested or `else if` with a bool or pointer, no label (kept, first test): attempt 113 | 2355 | 683 | 485 | 155 | 45 | 91 | 209 | 59 / 30 | 99 | 274 |
| 90 | `a && b` as flag or bool, no label (both edges) | 2355 | 683 | 584 | 155 | 45 | 91 | 209 | 59 / 30 | 97 | 274 |
| 90 | pointer against a call, 69.83, label | 2355 | 683 | 477 | 152 | 44 | 89 | 209 | 59 / 30 | 102 | 269 |
| 90 | first test 50, second fails at 28, both edges (the coordinator's sum) | 2355 | 683 | 437 | 155 | 45 | 91 | 209 | 59 / 30 | 97 | 263 |
| 90 | first test 50, second fails at 29, both edges | 2355 | 683 | 441 | 155 | 45 | 91 | 209 | 59 / 30 | 97 | 263 |
| 90 | first test fails at 29, second 50, both edges | 2355 | 683 | 440 | 155 | 45 | 91 | 209 | 59 / 30 | 92 | 260 |
| 90 | first test fails at 28, second 50, both edges | 2355 | 683 | 437 | 155 | 45 | 91 | 209 | 59 / 30 | 91 | 260 |
| 90 | both tests fail at 39 (early returns of a late helper), both edges | 2355 | 683 | 429 | 155 | 45 | 91 | 209 | 59 / 30 | 92 | 263 |
| 90 | estimate 63.5 for the whole part | 2355 | 683 | 434 | 138 | 40 | 81 | 209 | 59 / 30 | 102 | 245 |
| 97 | 98's spelling | 2365 | 686 | 487 | 155 | 45 | 91 | 210 | 59 / 30 | 105 | 272 |
| 97 | `!a \|\| !b`, no label | 2365 | 686 | 100 | 155 | 45 | 91 | 210 | 59 / 30 | 89 | 272 |
| 97 | nested or `else if` with a bool or pointer, no label | 2365 | 686 | 487 | 155 | 45 | 91 | 210 | 59 / 30 | 105 | 272 |
| 97 | `a && b` as flag or bool, no label | 2365 | 686 | 587 | 155 | 45 | 91 | 210 | 59 / 30 | 103 | 272 |
| 97 | pointer against a call, label | 2365 | 686 | 479 | 153 | 44 | 90 | 210 | 59 / 30 | 105 | 266 |
| 97 | first test 50, second fails at 28, both edges | 2365 | 686 | 439 | 155 | 45 | 91 | 210 | 59 / 30 | 104 | 261 |
| 97 | first test 50, second fails at 29, both edges | 2365 | 686 | 442 | 155 | 45 | 91 | 210 | 59 / 30 | 103 | 261 |
| 97 | first test fails at 29, second 50, both edges | 2365 | 686 | 443 | 155 | 45 | 91 | 210 | 59 / 30 | 98 | 261 |
| 97 | first test fails at 28, second 50, both edges | 2365 | 686 | 439 | 155 | 45 | 91 | 210 | 59 / 30 | 99 | 258 |
| 97 | both tests fail at 39, both edges | 2365 | 686 | 431 | 155 | 45 | 91 | 210 | 59 / 30 | 99 | 261 |
| 97 | estimate 63.5 for the whole part | 2365 | 686 | 436 | 139 | 40 | 82 | 210 | 59 / 30 | 106 | 245 |

The head of 88 was not added: the rows differ from the head of 90 only by its factor (r63), and no row comes near.

What the table and the scans say:

1. **The first `TestPoint` has its call estimate in retail.** `python build/r71d.py w` (97 with blocks 74 and 81 set by hand):
   the edge from the first test to the second call keeps 272 neighbours only from 27 to 33 percent (25: 270, 35 and more: 262,
   50: 261, 71: 258 to 261 with 101 slots). The listing agrees: the failed first test falls through into the segment part at
   0x2a05ae and the second call stands far behind it at 0x2a0952. The share of the second test is free (28 to 72: no change).
   So "the first test without estimate" is refuted, in each of the three ways it could come about (the failed side begins with
   a call; the second call behind a label; the end points built between the calls, for which retail has no stores either:
   the second call takes `sp + 724` directly).
2. With the first test at 71/29 the rule of work item 1 leaves three numbers for a head without a label: 0.29 A x f2
   (at most 199), 0.71 A (485 to 487), 0.71 A + 0.29 A x f2 (485 and more). **None is 430 to 439, for any f2 and any order of
   the predecessors.** A helper that is inlined late does not change this: `return a && b` gives 0.61 A + 0.39 A x 0.5 (552),
   early returns give the kept edge 0.61 A (418) and move the first test to 61/39, which the block order refuses as well.
   Each call's result in a local of its own (`bool a = TP1; bool b = false; if (a) b = TP2; if (!a || !b)`) has no flag at all:
   the segment part then gets the real sum of two edges at the profile pass, 85.5 percent of the arm with the `trace` call
   and 75 without it, and every block of the part follows.
3. An estimate of 62.7 to 64.2 percent for the whole part has all slots but 245 neighbours; with the `frontHit || backHit`
   pass raised from 75 to about 80 percent as well (`python build/r71g.py`) it has 106 slots and 257 to 260. No estimate of
   GCC 4.4 gives either number (0.72 against 0.39 is 62.2, 0.73 against 0.39 is 63.35 and needs an early return).

### Work item 3: the head

No spelling of the two tests moves the `moving` test (column M). The frequencies are normalised to the header of the shape
loop (10000; the latch has 9900 because every way through the body ends at the latch); the tests stand behind the `moving`
test, and none of them adds a way out of the loop, so neither the most frequent block nor its edges change. A way out of the
loop inside the body would raise the blocks in front of and behind the loop, not the body. So the factor of 1.0024 to 1.0046
does not come from this place.

### New arithmetic for the open numbers (dumps of 98, `178r.ira`, the slot list)

- Block 74: `&reversed` (r1752) has four references in block 30 (frequency 100, in front of the loop guard) and one in block
  74, so it weighs 40 + tens(74); the pair weighs 4 x tens(203) and r135 61 + tens(203). With block 203 at 21 tens, block 74
  must have exactly 43 tens. This is the condition of r68 and r70; nothing softens it (a tie at 44 tens loses in the model).
- Block 81 is **not** needed on its own. `&fraction` (r1791) weighs 50 + tens(74) + tens(81) and r1792 weighs
  38 + 4 x tens(81) + 3 x tens(83) (block 203 at 21 tens); retail's order r1791, r1792, `minBottom` (100) needs
  tens(81) + tens(83) of 18 or less (19 now) and 4 x tens(81) + 3 x tens(83) of 63 or more. So block 81 at 130 to 149 **or
  block 83 (the block behind a successful `intersectLine`, 45 now) at 30 to 39 with block 81 unchanged**
  (`python build/r71f.py`: 106 slots, 272 neighbours with `{74: 436, 83: 38}`).
- Blocks 74, 81, 83 and 89 (the front-hit block, which must be below 89.5) are the same kind of block: the unlabelled first
  block of an arm, merged at expand with the block of an inlined constructor's label behind it, so the RTL block has the
  frequency of the first tree block. The model has 106 slots and 272 neighbours with these four at 0.9 of their estimates
  (436, 139, 40, 82) and every other block as in 97. Three of the four are not reached by a flag (the tests of
  `collisionMeshData`, of `intersectLine` and of `frontHit`), so the kept copy of a threaded test explains at most block 74.
  Not found: what lowers the first tree block of such an arm and not the label block behind it.

### Attempt of this visit

| Attempt | Change | Size | Different lines of 3410 | Neighbours | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 98 | base, rebuilt unchanged | 7908 | 560 | 275 of 290 | 101 | 48 |
| 113 | 98 with a named bool and nested tests, without `b2Vec2 unusedStart` | 7908 | 560 | 275 of 290 | 101 | 50 |

Result of 113: the prediction held in every point that was predicted. `063t.mergephi2` has the predecessors in the order
failed first test (71 percent), failed second, the block of `crossing = false`; after `vrp1` the kept copy holds `xf`, has both
failed edges as predecessors and the frequency 485; the TestPoint arm is the duplicate with 99; the block of the calls has 485
in every dump and r1752 weighs 88. The object code is that of 98 except two instructions in block 251 (+0x170e `adds r0, r4`,
`adds r1, r6`; 98 and retail have r6, r4): the same exchange as in 105, which also had no label of `unusedStart` in front of
`xf`. So that label is what orders the two names there, and 113 is two chain lines worse than 98. Not kept.

### New compiler facts

- `thread_block`: the kept copy has the frequency of the edge of predecessor 0, a duplicate the sum of its edges (rules 1 to 4
  above; 98, 113, and 100/101/102 of r67 fit without exception).
- The order of the predecessors of a flag's PHI block: a flag that the front end makes for `a || b` with calls has the direct
  edge of the last term first, then the empty block of the other value, then the earlier terms; nested `if`s have the edges
  in source order with the assignment block last; `a && b` (flag or bool) has the direct edge of the last term and behind it
  one forwarder for the short-circuit ways. The cause is the unordered removal of the forwarder's edge.
- The first block of an arm behind a threaded flag has the frequency of an edge even where the blocks behind it keep the
  estimate: in 98 the TestPoint arm's head has 99 and the mesh arm's head 64, the capsule arm's head 124.
- The empty constructor label at the head of the segment part moves no frequency when the kept copy has the same number; it
  orders two SSA names of block 251 (113, 105).

### Tools checked this visit

The order of the predecessors (four spellings, calculated; one compiled); a named bool with nested tests (113); `a && b` as
flag or bool (calculated: 584) and `else if` (calculated: 485); each result in a local of its own (calculated: no flag, 75 or 85.5 percent); a late helper
with `return a && b` and with early returns (calculated: 552 and 418); the second call behind a label and the end points built
between the calls (calculated: first test 50/50, refused by the block order and by the listing); an equal or positive
comparison on the second test (calculated: only together with the first test at 50); the estimate of the whole part with a
higher pass of `frontHit || backHit` (calculated); the head (unchanged in every row).

### Inferred statements

113: those of 98 without `b2Vec2 unusedStart`, and the bool `crossing`. Not kept.

### Next steps

1. Leave the two `TestPoint` tests: the first has the call estimate, the flag's copies give 99, 485 or 584, and the estimate of
   the part cannot fall to 64 percent without losing the block order.
2. The open numbers are now four blocks of one kind (74 at 430 to 439; 81 at 130 to 149 or 83 at 30 to 39; 89 below 89.5),
   each the unlabelled first block of an arm in front of a constructor label. Look for what gives such a block a lower
   frequency than the label block behind it: read `134r.expand` and the RTL dumps up to `178r.ira` of 98 for these four
   blocks (which tree blocks each RTL block holds, and whether a pass between expand and the allocator changes a frequency),
   and compare with arms whose first block is right (the polygon case, block 203).
3. Block 83 alone: the arm behind `intersectLine` has the call estimate (29 percent of 155) because its first block holds a
   call; 19 to 25 percent of 155 would do with block 81 unchanged.
4. The head stays as r70 left it (factor 1.0024 to 1.0046 behind the filter).
5. Do not repeat: any spelling of the two `TestPoint` tests for block 74, the first test without its call estimate, a helper
   around the two calls.

### Prediction of attempt 113 (written before the compile)

**113: 98 with a named bool and nested tests in place of `!a || !b`, without the first empty `b2Vec2`:**
`bool crossing = true; if (TestPoint(p1)) { if (TestPoint(p2)) crossing = false; } if (crossing) { xf; b2Vec2 unused; calls ... } else { trace; ... }`.
One change against 98 (the bool `crossing` is inferred; `b2Vec2 unusedStart` is removed).
Reason: the rule read in `064t.vrp1` and `075t.dom1` of 98 (below). The PHI block of a nested form has its predecessors in the
order of the edges (failed first `TestPoint`, failed second, the block of `crossing = false`). All three are threaded, the test
block is kept for the target of predecessor 0 and gets the frequency of that edge: 71 percent of the arm, 485, the same number
as the estimate. The head of the segment part has no label now and is merged into the kept copy; the block of the calls behind
the label of `unused` keeps the estimate (485). The TestPoint arm is the duplicate with its one edge (99), as in 98.
Calculated (`python build/r71e.py`, row "nested bool/pointer, no label"): every frequency of 98; model 99 slots, 274 neighbours
(the model's numbers for 98).
Prediction: `040t.profile` as 98 (first test 71/29, second 50/50, flag 71/29); the block of the `TestSegment` calls at 485 in
`vrp1`, `dom1`, `final_cleanup` and in the allocator (r1752 weighs 88); 101 slots, 275 neighbours, 7908 bytes. Not predictable:
the SSA names (the label of `unusedStart` was once added for them, and the bool takes a PHI name): a few chain lines more or
less than 48. If the object code is that of 98, `unusedStart` is not needed and the rule holds in `vrp1` for this order too.

Result of 113: see the section "Attempt of this visit" above. 7908 bytes, 560 different lines, 275 of 290 neighbours, 101
slots, 50 chain lines; the frequencies and the kept copy exactly as predicted, two instructions of block 251 exchanged
against 98 (not predictable, as the prediction said).

## Update 2026-12-27 (r70-w3): the join cannot be written without a jump; the polygon case fixes the vehicle flag's false side at 208.3 to 209.9

Total attempts: 112. One of the six allowed attempts was used (112); for the other five no form was left that the calculation
supports. None matches. **108 stays the base for the slots and 98 the best form without a `goto`; nothing new is saved as a patch.**
108 was rebuilt unchanged with all dumps (same object file, md5 86609772...; no attempt; the rebuild folder was deleted). The unit
and the configuration were never changed. Scripts of this visit are in `build/r70` (untracked): `k.py` (the join written with a
bool, calculated with `build/r69/forms.py`), `a.py` to `e.py` (model scans), `ret.txt` (retail's listing with offsets). Source and
comparison of 112: `build/r37/tr112.cpp`, `.cmp`, `build/r62/cd_tr112.txt`; its dump folder was deleted.

### (A) The join: no structured spelling exists (calculated, then attempt 112)

The join of 108 needs two edges that come from different places and carry no other stream: the failed TestPoint flag (485) and the
moving shapes in range (418). Three facts close it.

1. **A bool or a joined condition cannot give it** (`python build/r70/k.py`). Every spelling with `bool inside`, with
   `if (moving ? inRange : !(TestPoint && TestPoint))` or with `if (!moving && inside) ... else if (!moving) ... else ...` has one
   test block K that all 1101 shapes pass (683 not moving, 418 moving in range). The profile pass then needs K at 81.7 to 83.5
   percent for the join side, and no estimate of GCC 4.4 is there: 71 (call) gives 81 slots, 50 gives 57, 85 (pointer) 103,
   69.83 gives 80; `moving` tested first gives 65 to 80. Only the direct edges of 107 and 108 give 106.
2. **With direct edges the TestPoint arm stands in front of the TestSegment part.** In structured code a join is reached only from
   statements in front of it, so the TestPoint tests and the range tests stand in front of the join; the shapes that contain both
   ends must leave before the join and cannot come back behind the TestSegment part without a flag (fact 1) or a jump. The chain
   order is then that of 107, with the update written twice or reached by `goto`.
3. **Attempt 112 (the update written twice, no label) is worse than 107**: 8000 bytes, 757 different lines, 256 neighbours, 101
   slots (136 spilled pseudos, one more than retail; `closestNormal` and `slopedNormal` move), 121 chain lines. The two updates are
   not joined by cross-jumping; the chain differs in the same blocks as 107 (the `TestSegment` block 23 lines, the update 37).

So the second test of `moving` is an experiment that produces the right slots, not the source. Retail's order of the insn chain
(TestPoint tests, TestSegment part, TestPoint arm, update, range tests, vehicle test) is the `if (!moving) { if (!TP || !TP) {...}
else {...} update } else {...}` of 98.

### (2) The two copies of the heights and range tests (listing)

They are the same insn for insn (0x2a01d4 to 0x2a0222 with 0x2a06c4 to 0x2a06ec in the moving arm; 0x2a0966 to 0x2a09b6 in the
TestPoint arm: the same registers `sl`, r5 and the slots 28 and 32), and they are two pieces of source. One piece for both would be
entered through a joined condition (fact 1 of A) and would need a test of `moving` behind each range test, because the arms go on
differently (vehicle test against the cap tests); threading in GCC 4.4 copies one block per way, not a region with two calls, and
retail has one test of `moving` in the loop. A helper that is inlined late puts a call at the head of the moving arm: the `moving`
test then is 50/50 (calls on both sides) and the arm falls to 1177. So the three `trace` calls stay inferred.

### (3) and (B): what the polygon case needs, read from the dumps

**New fact (dumps of 98 and 108, object files of 109 and 111).** Two blocks decide the polygon case, and both are whole tens of
the rounded block frequency (`REG_FREQ_FROM_BB` divides the integer frequency by 10):
- the block of the polygon's `TestSegment` must have 5 tens (rounded frequency 59 or less): `&body->xf` (r1281, two references
  there) then costs 120 and is pushed in front of `moving`, which gives `GetBody()` in r2. 108 has 64 (cost 144, priority 8 with 17
  conflicts left; `moving` 1304 with 169 left, priority 7).
- the block behind the successful `TestSegment` (the load of `info->low`, r466) must have 3 tens (rounded 30 or more): r466 has two
  references there and one in a block of 1; with 3 tens it costs 56 and keeps r5, with 2 tens it costs 40, is spilled, and r5 is
  free for the addresses of the four heights. That is the changed code of 109 (block 26) and 111 (27): `ldr r3, [r4, #4]` and
  `str r3, [sp, #32]` where retail has `ldr r5, [r4, #4]`. 98 has 59 and 30 (`132t.final_cleanup` blocks 241 and 242), 108 has 64
  and 32.

Both blocks round separately and the second is half of the first, so **the case must be 59.0 to 59.5 before rounding**. With the
`GetBody()` test at 85 and three switch edges that is the false side of the vehicle flag at **208.3 to 209.9**. 98 has 209.0. On the
graph of 108 the false side is 226 and the test would need 78.4 to 79.1 percent; the pointer estimate against an early return
(78.37) gives 58.97 and 29.49, which rounds to 29. So the join cannot give retail's polygon case: **the type switch has the
frequencies of 98.**

What follows for the rest (calculated, `python build/r70/d.py`, `e.py`):
- The capsule arm is the other side of the same flag. A flag is 50/50, so block 203 is 209.5 to 209.9 (21 tens, not 22), the flag
  block 419.0 to 419.9, and the `moving` test **2360.6 to 2366.1**. That is the window which the push of `moving` (2360 or more on
  98's graph) and r9/fp in the edge search (right only in 96 and 97) gave independently. Attempt 97 (factor 1.0044 from the
  diagnostic group test at 71) is inside it: 105 slots, 13 chain lines.
- With block 203 at 21 tens the slots 96/100/104 need the `TestSegment` block at exactly 43 tens (430 to 439; 487 in 97), and the
  six lines at +0xc20 need the front-hit block below 89.5 (91 in 97). Model: `moving` test 2365, vehicle flag 50, TestSegment part at
  63 to 64 percent of its arm gives 106 slots (the last update said that no point with the flag at 50 has them; its grid did not
  hold this one). With the whole TestSegment part scaled the neighbours fall from 272 to 245; with only blocks 74 (436) and 81 (the
  block of the mesh intersection, 139 for 155) low and the others as in 97 the model has 106 slots and 272 neighbours.
- So two numbers are open on the graph of 98, and no `goto`: the head (factor 1.0024 to 1.0046 behind the filter) and the
  `TestSegment` block at 62.7 to 64.2 percent of the non-moving shapes with the blocks behind it near the 71 percent of now. A block
  below the sum of its successors is not a flow; it is the kept copy of a fully threaded test (r67), which takes a frequency of
  edges, not the estimate. Not found: which edges. Sums that fall into the window at 2365: first TestPoint without estimate plus
  the second at 28 (439), 85 percent of 75 percent (437). The failed first TestPoint at 29 plus half of the rest gives 442, one
  ten too many.
- Estimates near the wanted factor for the type switch on 108's graph (none natural, none compiled): 0.5 * 0.5 (two flags) puts a
  call at the head of the polygon arm (29 percent, case 33); 0.85 * 0.29 = 55.7 and 27.9 (2 tens behind); a redundant test needs
  92.2 to 93.0 percent.

### Attempts of this visit

| Attempt | Change | Size | Different lines of 3410 | Neighbours | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 108 | base, rebuilt unchanged | 7900 | 592 | 262 of 291 | 106 | 22 |
| 112 | 107 with the update of the TestPoint arm written out and `continue`, no `goto` | 8000 | 757 | 256 of 294 | 101 | 121 |

### New compiler facts

- A spill cost counts each reference with the block frequency divided by 10 as an integer. A block of 59 and its half of 30 are
  5 and 3 tens; 64 and 32 are 6 and 3; 54 and 27 are 5 and 2 (dumps of 98 and 108; object files of 109 and 111).
- Two source copies of a statement sequence that end different arms are not joined after reload when their reload registers
  differ; the spilled components of a vector that both copies store get other slots (112).
- A condition that joins a `bool` parameter with a flag of calls is one test block for all ways; the direct edges of a nested
  form cannot be had from it (`k.py`).

### Tools checked this visit

A bool set in front and tested behind, a joined condition, `moving` first or the flag first (calculated, 8 forms); the update
written twice (112); two flags and an `if` chain in place of the type switch (calculated); a redundant test in front of the switch
(calculated: window 92.2 to 93.0); a late helper for the heights (calculated: `moving` test 50/50); the push replay on 108 with
r1281 and `moving` at other costs; the model with the head of 97, the flag at 50 and the TestSegment part from 62 to 71 percent;
block by block restore of the TestSegment part (`e.py`).

### Inferred statements

112: those of 107 without the label and the `goto` (`RayTrace`/`trace` three times, `getPolygonShape`, `onSlope` in both places and
declared in front of the `moving` test, the vertex count, the two empty `b2Vec2`), and the update of the TestPoint arm written out.
Not kept.

### Next steps

1. Leave the join. Work on 97 (98 with the head factor): it needs the `TestSegment` block at 430 to 439 and the front-hit block
   below 89.5 with the type switch, the capsule arm and the head as they are.
2. Read in the dumps of 98 (`064t.vrp1`, `075t.dom1`) which block of the threaded TestPoint flag is kept and with which frequency,
   and calculate the spellings of the two TestPoint tests (`&&` against `||`, the arms exchanged, a named bool, nested tests) for
   a kept copy of 430 to 439 in front of unchanged estimates. The first empty `b2Vec2` only keeps the estimate; without it the
   block takes the edge frequency.
3. The head: a filter form with a factor of 1.0024 to 1.0046 (r62 and r63 list the estimates that give it).
4. Do not repeat: the join with a bool, the update twice, a lower polygon case on the graph of 108 (the case must be 59.0 to 59.5).

### Prediction of attempt 112 (written before the compile)

**112: 107 without the `goto`: the TestPoint arm gets its own update and a `continue`** (the coordinator's idea "the update standing
twice"; structured code, no label): `if (!moving) { if (TestPoint && TestPoint) { trace; heights; range tests; fraction and normal;
if (closest > fraction) { closest = fraction; closestNormal = normal; if (hitShape) *hitShape = shapes[i]; } continue; } } else {
heights; range tests with continue } if (!moving) { TestSegment part; update } else { vehicle test ... }`. Everything else as 107
(three `trace` calls, both empty `b2Vec2`, both `onSlope` flags).
Calculated: the profile graph is that of 107 and 108 (the failed TestPoint flag, 485, and the moving shapes in range, 418, meet in
front of the second `moving` test: 451.5 on each side); the update of the TestPoint arm is a copy of its own (about 99), the common
update loses that stream. Slot model as `Z1`: 106.
Prediction: 106 of 106 slots; one `moving` test in the loop. The insn chain has the order of 107 (TestPoint tests, TestPoint arm
with its update, range tests, TestSegment part, update, vehicle test), so the reload registers of the `TestSegment` block and of
the common update differ from retail as in 107: 90 to 110 chain lines. The two updates are then not equal insn for insn (other
reload registers), cross-jumping after reload cannot join them, and the function is 30 to 50 bytes longer than 107 (7904):
7930 to 7960. If the size stays at 7904 and the chain lines fall below 30, the form is the natural spelling of the join.

Result of 112: 8000 bytes, 757 different lines, 256 of 294 neighbours, 101 slots, 121 chain lines. Right: one test of `moving` in
the loop, the chain order of 107, the two updates stay separate, the function is longer. Wrong: the slots. The model does not hold
the second update: `closestNormal` is stored in two places now, its components and `slopedNormal$Z` take other slots, and one more
pseudo is spilled (136). The size is 40 bytes above the predicted range.

## Update 2026-12-27 (r69-w3): `moving` tested more than once (calculated for every form), a second test at a join of both arms, attempts 107 to 111

Total attempts: 111. Five of the six allowed attempts were used (107 to 111); the sixth was not used because no calculated form was
left. None matches. **Attempt 108 is the new base** ([LevelObjectTestRay-attempt108.patch](LevelObjectTestRay-attempt108.patch),
source `build/r37/tr108.cpp`, dumps `build/r37/tr108`): 7900 bytes (retail 7908), 592 different lines, 262 of 291 neighbours,
**106 of 106 slots (every slot in retail's place for the first time), 22 lines in the chain comparison** (98: 48; the diagnostic 97:
13 with 105 slots). 98 stays the best form without a `goto`. 98 was not rebuilt (its dumps were still there). The unit and the
configuration were never changed. Scripts of this visit are in `build/r69` (untracked): `forms.py` (the calculator of work item 2),
`cfg.py` (the profile graph of a tag in one line per block), `z.py`, `zg.py`, `zh.py`, `zo.py`, `zs.py` (scans round the new form),
`g1.py`. The dump folders of 107, 109, 110 and 111 were deleted; their sources and comparisons are `build/r37/tr<N>.cpp`, `.cmp`
and `build/r62/cd_tr<N>.txt`.

**What was found.** The coordinator's idea is right in its mechanism: a second test of `moving` that stands at a join of the two
arms is threaded away on every incoming edge and leaves one test in the code, but at the profile pass its block holds both streams
and divides their sum 50/50. One such join gives both windows at once: the shapes that are not inside (485, the TestPoint flag) and
the moving shapes in range (418) meet in front of `if (!moving) { TestSegment part } else { vehicle test }`; each side gets 451.5.
The TestSegment part falls to 66.1 percent of its arm and the capsule block rises to 226. That is the "one shift" of the last update.
With it all 106 slots, the six lines at +0xc20 and the `moving` priority (7 at 1304, because fewer conflicts are left) come right
without any change of the head: **the `moving` test at 2360 is no longer needed.**

### Work item 1: the tests of slot 56 in retail's loop (listing)

Retail loads slot 56 at 0x29fe96 (capsule set-up), 0x2a01cc (the shape loop), 0x2a058c (the same test, copied by the block
reordering pass into the block that sets `sloped = 1.0f`; the load stands in front of the constant) and 0x2a03ac (behind the loop).
So the loop has one test: `moving` true falls through to the owner test of the moving arm (0x2a01d4), false goes to the first
`TestPoint` (0x2a059a). Every form below must end in that: a further test of `moving` is either nested in one arm (folded by `vrp1`,
it scales its region down by its estimate) or stands at a join of both arms (threaded on every edge by `vrp1`, since the value is
known in each predecessor; the blocks behind it keep the estimates of the merged block). A test at a join needs a pure test
block: the code on both sides is separate in retail (two `isVehicle` calls, two range tests, two updates), so nothing with code can
be shared.

### Work item 2: every form with more than one test (calculated, `python build/r69/forms.py`)

Exact emulation of the profile pass on the edited graph of 88 with the head of 90, then the slot model and the block order model
(the route of `build/r67/div.py`). Columns: profile frequencies; wanted are TestSegment part 440 to 475, capsule 219.5 to 229,
polygon case below 59.5.

| Form | Slots | Neighbours | Segment arm | TestSegment part | TestPoint arm | Vehicle flag block | Capsule | Polygon |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 98 | 99 | 274 | 683 | 485 | 198 | 418 | 209 | 59 |
| `if (!moving) {segment} if (moving) {moving arm}` | 57 | 259 | 683 | 485 | 198 | 248 | 124 | 35 |
| `if (moving) {moving arm} if (!moving) {segment}` | 37 | 231 | 399 | 284 | 116 | 294 | 147 | 42 |
| update behind both arms under `if (!moving)` | 99 | 274 | 683 | 485 | 198 | 418 | 209 | 59 (update 300 for 316) |
| `if (moving) {range} if (!moving) {segment} else {vehicle}` | 57 | 226 | 427 | 303 | 124 | 1045 | 522 | 148 |
| segment, else range; then `moving && body && owner && isVehicle`, `else if (moving && body)` | 74 | 256 | 683 | 485 | 198 | 734 | 367 | 52 |
| the coordinator's first form (range first; capsule, type switch, segment) | 52 | 226 | 213 | 152 | 62 | 1472 | 736 | 148 |
| redundant `moving &&` in the vehicle condition (inside the flag) | 99 | 274 | 683 | 485 | 198 | 418 | 209 | 59 |
| `else if (moving && body)` | 100 | 265 | 683 | 485 | 198 | 418 | 209 | 30 |
| `if (!moving && (!TP1 \|\| !TP2)) {TestSegment} else if (!moving) {TestPoint arm} else {moving}` | 56 | 228 | 683 | 1177 | 341 | 209 | 104 | 30 |
| **not-inside shapes and moving shapes in range join, then `if (!moving) {TestSegment part} else {vehicle}`** | **106** | 259 | 683 | 451 | 198 | 451 | 226 | 64 |

Rules that the table shows: a test of `moving` with no call at the head of either side is 50/50; a join of two streams a and b in
front of it gives each side (a + b) / 2, so a form is near retail only where the two streams are nearly equal (485 and 418: the
only such pair in the loop besides the two ends of the arms, 316 and about 312, which the row "update behind both arms" uses and
which moves nothing that matters). A flag with `moving` as a term is 50/50 like every flag. Every other order of the arms moves
the frequencies by a factor of 1.5 or more. The new form is an isolated point of the model: the second test at 49 or 51 percent
gives 101 or 103 slots (`python build/r69/z.py`). The three `trace` calls stay the best choice on the new graph
(`python build/r69/zs.py`: 259 neighbours with all three, 254 to 258 without one of the range calls, 247 with a flag of 50).

### Attempts of this visit

| Attempt | Change | Size | Different lines of 3410 | Neighbours | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 98 | base, not compiled again | 7908 | 560 | 275 of 290 | 101 | 48 |
| 107 | TestPoint arm and range tests first, then the second test (source order changed, `goto update`) | 7904 | 681 | 260 of 291 | 106 | 98 |
| 108 | the same graph in the source order of 98 (`narrow:`, `goto vehicle`, `goto narrow`, `vehicle:`) | 7900 | 592 | 262 of 291 | 106 | 22 |
| 109 | 108 with a `trace` call in front of the type switch | 7872 | 664 | 251 of 290 | (100 of 135 pseudos) | 100 |
| 110 | 108 with `else if (shapes[i]->GetBody() && info)` | 7868 | 775 | 250 of 290 | (102 of 135) | 113 |
| 111 | 108 with `if (info)` in front of the type switch | 7880 | 693 | 251 of 290 | (100 of 135) | 100 |

Every prediction and result stands below, in the order of the compiles.

### What is left in 108

1. **`GetBody()` in r1 with the start of the polygon case (17 chain lines).** On this graph it needs only the polygon case at 55 to
   59 (it has 64; 54.4 and less changes the code of the case, 109 and 111). The capsule block must stay at 226. With the vehicle
   flag block at 451 that is a factor of 0.241 to 0.263 from the flag's false edge to the case (0.2833 now: 85 percent of the
   `GetBody()` test, a third of the switch); no estimate known gives it (0.85 * 0.85 / 3 = 0.241 is 111, 0.6983 / 3 is 109).
   Read the other way: the type switch has the frequency of 98 (flag block 418) and only the capsule arm has the mean. A join that
   feeds the capsule arm and the TestSegment part but not the type switch was not found.
2. **r9/fp in the edge search (4 lines)**, as in 98; right only in 96 and 97 (with the factor of the head).
3. **Block order, 262 of 291, and with it the size (8 bytes short).** The new differences against 98 are ties of blocks of 21
   (blocks 91, 93, 94 of `build/r51/ord.py tr108`), the group 133 to 144 with 232 to 235, and blocks 102 and 320. Not analysed.
4. **The spelling.** The join stands in front of the TestSegment part and is reached from the range tests, which stand behind
   the update in the insn chain. In structured code a join is reached only from statements in front of it, so the form of 108
   needs a jump backwards. 107 shows that the order of the chain matters: with the TestPoint arm and the range tests in front
   the reload registers of the `TestSegment` block, of the update and of the polygon case move (98 lines). A structured spelling
   must keep the chain order TestPoint tests, TestSegment part, TestPoint arm, update, range tests, vehicle test, or it must be
   shown that another order gives the same registers.

### New compiler facts (each read in the dumps of an attempt)

- A test of an invariant `bool` at a join of the arms of an earlier test of the same variable is threaded on every incoming edge
  and leaves no code; both sides keep the mean of the streams from the profile pass to the allocator, the labelled first block
  included (107, 108: 451 in every dump).
- The insn chain that reload walks follows the source order of the blocks; frequencies alone do not repair registers when the
  source order differs (107 against 108).
- `a->inlineAccessor() && pointer` is stored in a flag: the accessor is still a call when the front end gimplifies the condition
  (110). A nested `if (pointer)` is not (111).
- With fewer conflicts left `moving` reaches priority 7 at cost 1304; the threshold of the `moving` test (2360) of the last
  updates belongs to the graph of 98 only.
- The polygon case of the moving arm changes its code when its frequency falls from 59 to 54 (one spilled pseudo fewer); a
  `trace` call and a folded pointer test at the same place give the same code (109, 111).

### Tools checked this visit

Several tests of one invariant (new): two statements in place of `else`, a redundant test in a flag and in an `else if`, a test at
a join in every position that leaves retail's single test (table). A redundant test that is folded (111). A late call at the head
of an arm (109). `&&` against nested tests (110 against 111). The three `trace` calls on the new graph (model).

### Inferred statements

108: those of 98 (`RayTrace`/`trace` three times, `getPolygonShape`, `onSlope` in both places, the vertex count in front of the
edge search, the two empty `b2Vec2`) and new, as an experiment and not as a source claim: `onSlope` of the segment arm declared in
front of the `moving` test, the labels `narrow` and `vehicle`, `if (moving) goto vehicle;`, `goto narrow;`. 109 adds a fourth `trace`
call, 110 `&& info`, 111 `if (info)`; none of the three is kept.

### Next steps

1. Take 108 as the base for the frequencies and 98 as the base for the spelling. The target is a form with the graph of 108 that
   needs no jump backwards, or a proof from the chain comparison that the range tests may stand in front of the TestPoint tests.
   Not tried: `if (moving) { range tests } else { TestPoint tests ... }` orders in which the TestPoint arm leaves through its
   own update; each needs a prediction of the reload rotation (the blocks in front of the `TestSegment` block and of the update).
2. For the polygon case: look for the join that gives the capsule arm 226 and leaves the type switch at 209 * 0.85 / 3. The
   numbers allow it only if the vehicle flag is decided in front of the join (flag block 418) and the capsule arm alone stands
   behind it; calculate with `build/r69/forms.py` (add a function with `@form`) before any compile. Do not lower the case by an
   estimate: 109 and 111 show the window is 55 to 59 and the table of estimates has nothing there.
3. Block order after that: the ties of 21 in the TestSegment part first (`python build/r51/ord.py tr108`).
4. Do not repeat: a late call or a pointer test in front of the type switch, `&& info` in the `else if`, the source order of 107.


### Prediction of attempt 107 (written before the compile)

**107: 98 with the arms cut in two phases and `moving` tested twice** (experiment that decides a question of the model; the `goto` is
not a source claim): `bool onSlope = false; if (!moving) { if (TestPoint(p1) && TestPoint(p2)) { trace; TestPoint arm; goto update; } }
else { low/high; range tests with continue } if (!moving) { { TestSegment part } update: ... } else { vehicle test, capsule, type
switch }`. Nothing else is changed (the two empty `b2Vec2`, the three `trace` calls and both `onSlope` flags stay).
Reason: a test of `moving` at a join of both arms is threaded away on every incoming edge (the value is known on each), so the
code keeps one test, but at the profile pass its block holds both streams and divides them 50/50 (no arm starts with a call: the
TestSegment part starts with the label of the empty `b2Vec2`, the other arm with the `GetBody()` test). The streams at this join are
the non-moving shapes that are not inside (485, the 71 percent of the TestPoint flag) and the moving shapes in range (418): 903, so
451.5 for each side. One statement moves both windows: the TestSegment part falls from 485 to 451.5 (66.1 percent of its arm; wanted
64.5 to 69.6) and the vehicle flag block rises from 418 to 451.5 (capsule block 203 at 226; wanted 219.5 or more).
Calculated (`python build/r69/forms.py Z1_crossing_joins_moving_in_range`, exact emulation of the profile pass on the edited graph of
88 with the head of 90): `moving` test 2355, segment arm 683, TestPoint arm 198, TestSegment part 451, front-hit block 85, update
join 298 (316), vehicle flag block 451, capsule block 226, type switch 192, circle and polygon case 64 (59). Slot model: **106 of 106**
(98: 99 in the model, 101 real); the point is isolated (the second test at 49 or 51 percent gives 101 or 103). Block order model: 259
neighbours (98: 274), the loss comes from blocks of 21 to 45 in the TestSegment part that pass ties.
Prediction: one test of `moving` in the loop, the instructions of 98; slots 136/140/144 right (`useMesh` test block 339); slot 104
(r135 83 against the pair 88) right; slots 96/100 right if the block of the `TestSegment` calls has 479 or less (estimate 451). Open:
by the rule of r67 the first block behind a fully threaded test takes an edge frequency; if that is the 485 of the failed first
`TestPoint`, r1752 weighs 88 like the pair and stays in front (104 or 105 slots). `GetBody()` stays in r1: `moving` keeps 1304
(priority 6) and r1281 rises to 144 (polygon case 64). Size 7908 to 7924. Not predictable: `onSlope` at the scope of the loop body
and the label change SSA names (r9/fp, the copies at +0x480).

Result of 107: 7904 bytes, 681 different lines, 260 of 291 neighbours, **106 of 106 slots (the first form with every slot in
retail's place)**, 98 lines in the chain comparison. The frequencies are as calculated: `python build/r67/trk.py tr107 "&backNormal,
&reversed"` gives 451 from `040t.profile` to `final_cleanup` (the labelled blocks keep the estimate; the first block too), the model's
neighbour count was 259. One test of `moving` is left in the loop. As predicted `GetBody()` stays in r1; in the allocator `moving`
now has priority 7 at 1304 (fewer conflicts left) and r1281 priority 9 at 144, so on this graph r2 needs only the polygon case
below 59.5 (cost 120), no longer the `moving` test at 2360. Not predicted: 98 chain lines. They are reload registers, not slots: the
block of the `TestSegment` calls (16 lines), the update blocks (about 40), the start of the polygon case, block 252. Cause: the
insn chain follows the source order, and 107 moved the TestPoint arm and the range tests in front of the TestSegment part; the
rotation of the reload registers starts each block where the block in front of it in the chain ended. So retail's chain order is
that of 98 (TestPoint tests, TestSegment part, TestPoint arm, update, range tests, vehicle test) and its frequencies are those of 107.

### Prediction of attempt 108 (written before the compile)

**108: 98 with the join of 107 written with two `goto`** (experiment, not a source claim): the source order of 98 is kept; the
TestSegment part starts with `narrow: if (moving) goto vehicle;`, and the moving arm goes `goto narrow;` behind its range tests, with
the label `vehicle:` in front of the vehicle test; `onSlope` of the segment arm is declared in front of the `moving` test (the jump
may not cross its initialisation). The graph at the profile pass is that of 107 (join of 485 and 418, second `moving` test 50/50);
the blocks are numbered as in 98.
Prediction: the frequencies of 107 (TestSegment part 451, vehicle flag block 451, capsule block 226, polygon case 64); **106 slots**;
the reload registers of 98, so the chain comparison falls from 48 lines to about 15 to 25: the lines of the slots 96/100/104 and
136/140/144 go, the six at +0xc20 go (front-hit block 85), `GetBody()` stays in r1 with the start of the polygon case (r1281 at
144), r9/fp and block 251 open. Neighbours about 260 as 107. Size 7904 to 7916.

Result of 108: 7900 bytes, 592 different lines, 262 of 291 neighbours, **106 of 106 slots, 22 lines in the chain comparison**.
As predicted in every point: the frequencies of 107, the reload registers of 98, and what is left in the chain is `GetBody()` in r1
(+0x632, +0x636, +0xdf8, +0xdfc), the start of the polygon case that follows from it (13 lines in blocks 213/215), r9/fp in the edge
search (4 lines) and the pool artefact. The six lines at +0xc20 and all slot lines are gone. In the allocator `moving` has priority 7
at 1304 and r1281 priority 9 at 144; replay (`MV=490 python build/r68/whatif2.py tr108 cost=r1281:120`): with r1281 at 120 or 128
it is pushed in front of `moving`. So on this graph `GetBody()` in r2 needs only the polygon case below 59.5 (it has 64).

### Prediction of attempt 109 (written before the compile)

**109: 108 with `trace(RayTrace<int>::event);` as the first statement of the arm `else if (shapes[i]->GetBody())`, in front of the
type switch** (inferred; the same statement as attempt 92 on the old graph). One change against 108. Reason: the polygon case is
the vehicle flag block / 2 * 0.85 / 3 = 64 on the new graph and must be 50 to 59; the capsule block must stay, so only the
estimate of this test or the share of the case can change. A call at the head of the arm gives the test 69.83 percent (pointer and
call): type switch 158, circle and polygon case 52.5. Nothing else changes at the profile pass.
Calculated (`python build/r69/z.py`, row `Z k=6983`): 106 slots, 253 neighbours in the model (Z: 259).
Prediction: r1281 costs 120 (priority 7, cheaper than `moving`), is pushed in front of `moving`, **`GetBody()` in r2** and the
polygon case start as in retail: the chain comparison falls from 22 to about 5 lines (r9/fp and the pool artefact); 106 slots;
neighbours 255 to 260. Open: in 92 the same statement gave the case block 49 and exchanged the registers of `GetBody()` and of the
shape type (r3/r2); here the case block keeps 5 tens, but the switch block falls from 192 to 158 (97, which is right there, has 179).

Result of 109: 7872 bytes, 664 different lines, 251 neighbours, 100 of 135 spilled pseudos in place, 100 chain lines. Right: the
test has 69.83 percent, r1281 costs 120 with priority 7 and is pushed two places in front of `moving`, and **`GetBody()` is in r2**
at +0x632/+0x636. Wrong: the code of the polygon case changes (blocks 214 to 245 of the chain: other loads of the four heights, one
spilled pseudo fewer, 36 bytes less). A late call at the head of this arm is not neutral for the code, here as in 92. So the
register follows from the polygon case below 59.5 on this graph, and the `trace` call is not the way to get it.

### Prediction of attempt 110 (written before the compile)

**110: 108 with `else if (shapes[i]->GetBody() && info)`** (the redundant `&& info` is inferred; the loop head tests `info` in the
same way in two places). One change against 108. Reason: the condition holds no call, so it is two nested tests; `info` was
dereferenced before, so `vrp1` folds the second test and no code is left; at the profile pass it has the pointer estimate (85):
the cases of the type switch get 226 * 0.85 * 0.85 / 3 = 54.4 in place of 64, the block of the switch itself is merged into the
folded test and keeps 192. Nothing in front changes.
Calculated: polygon and circle case 54; slot model 106; block order model 253 (108: 259 in the model, 262 real).
Prediction: r1281 at 120 in front of `moving`, `GetBody()` in r2, the polygon case start as in retail (the 17 lines of 108 go), no
other instruction changes: about 5 chain lines (r9/fp and the pool artefact); 106 slots; neighbours 255 to 262; size 7900 to 7908.

Result of 110: 7868 bytes, 775 different lines, 250 neighbours, 102 of 135 spilled pseudos in place, 113 chain lines. **The
prediction of the profile was wrong.** `shapes[i]->GetBody() && info` is stored in a flag although nothing of it is a call after
inlining: `GetBody()` is still a call expression when the condition is gimplified, so the front end wraps the condition in a
clean-up point (`040t.profile` of `tr110`: `if (retval.62 != 0)`, 50/50). The cases get 226 * 0.5 / 3 = 38, the blocks of the
polygon case that had 16 fall to 9 or 10, below the border of a hot block (a block below 10 of 10000 is optimised for size), and
the code of the polygon case changes; `GetBody()` takes r3. New facts: an inline accessor in a `&&` condition makes a flag; the
polygon case must stay at 40 or more for its code and at 50 to 59 for r1281.

### Prediction of attempt 111 (written before the compile)

**111: 108 with `if (info)` in front of the type switch, inside `else if (shapes[i]->GetBody())`** (inferred, redundant; the form
that 110 meant, as a nested test without `&&`). One change against 108. A single pointer test is no flag: 85 percent. `vrp1` folds
it (`info` was dereferenced), the block of the switch is merged into it and keeps 192, the cases get 192 * 0.85 / 3 = 54.4; the
blocks of 16 in the polygon case get 13.6 and stay hot.
Prediction: r1281 at 120 in front of `moving`, `GetBody()` in r2, the polygon case start as in retail; about 5 chain lines; 106
slots; 255 to 262 neighbours; size 7900 to 7908. Open: whether the cases at 54 with the switch block at 192 keep the registers of
`GetBody()` and of the shape type (110 and 92 exchanged them with other frequencies).

Result of 111: 7880 bytes, 693 different lines, 251 neighbours, 100 of 135 spilled pseudos in place, 100 chain lines. The profile
is as calculated now (cases 54) and `GetBody()` is in r2, but the code of the polygon case changes in the same way as in 109 (one
spilled pseudo fewer; blocks 214 to 245 of the chain). 109 and 111 lower the polygon case by different means (a late call, a
folded pointer test) to 52.5 and 54.4 and give the same wrong code, 98 (59.2) and 108 (64) give retail's. **So the polygon case
must lie above 54.4 and below 59.5, and the cause in 109 was the frequency, not the call.** No sixth attempt: nothing known gives
that window with the capsule block at 226 (see next steps).

## Update 2026-12-27 (r68-w2): the windows measured again on 102's graph, the pointer estimate misses by 0.1 percent, attempts 104 to 106

Total attempts: 106. Three of the six allowed attempts were used (104 to 106); none matches and none is better than 102. The summary,
the table of attempts and the next steps stand at the end of this update; the sections are in the order of the work.

### Work item 3 first: the push of `moving` and block 74 on 102's own graph (replay of round 60, no compile)

102 was rebuilt unchanged (same object file, md5 756ad849...; no attempt; the rebuild dumps were deleted). The replay of round 60
(`build/r60/irasim.py`, here through `build/r68/whatif2.py`, which is `whatif.py` with the pseudo of `moving` as a parameter:
`MV=489 python build/r68/whatif2.py tr102 cost=r489:1316`) validates on 102 ("validate spills True", 208 of 208). `moving` is r489 in 102.

- **The threshold of `moving` is higher on 102 than on 98.** 98: cost 1309 gives priority 7 and `&body->xf` (r1281) in front of it
  (187 conflicts left plus one). 102: 1312 still gives priority 6; **1316 is needed** (188). The cost goes in steps of 8, so 102 needs
  1320, the `moving` test at **2370 to 2379**, not 2360. With the factor 1.0044 of attempt 94 the test is at 2365: cost 1312.
- Other ways to `GetBody()` in r2 on 102 (each replayed alone): r1281 at 112 or less (120 now: one of its three references in a block
  below 50); `moving` at 1312 together with `entry` (r942) at 152 or less (160 now). `entry` alone at any cost does nothing, and
  r1153 or r864 cheaper do nothing.
- The potential spills pushed in front of `moving` are the same set in 98 and 102 (r342, r340, r405/r406); the one conflict more is
  an allocno that is colourable in 98 at that point and not yet in 102.
- Block 74 with the pointer estimate: the estimate of the segment part is 69.83 percent of the arm, 477 at 2355. With the `moving`
  test at 2370 it is 480 (2370 * 0.29 * 0.6983 = 479.95). **So on 102 the two needs exclude each other if only the head moves**:
  r2 needs 2370 or more, block 74 below 480 needs 2369 or less. r2 must come from the conflict count of 98 (threshold 1309, test
  2360 to 2369) or from r1281, not from more frequency.
- The slot list of the allocator (`Slot N (freq,size)` in `178r.ira` of `tr102`): `minBottom` 100, then the shared slot of `low`
  (r396, 35) and `D.7533` (r328, 60: three references in block 203), then r1752 88, r135 81, the pair r1184/r1188 80 (40 each),
  r233 78. Retail's order needs, with c the tens of block 203 and b the tens of the block with the back `TestSegment`:
  100 > 3c + w(low), 4c > 40 + b, 40 + b > 61 + c. c = 22: b 44 to 47 **and `low` at 33 or less** (35 now; its references:
  blocks 86 (125), 87 (54), 98 (45), 94/109/142 (22 each), four blocks of 11 and four below 10 that count 1 each).

### Prediction of attempt 104 (written before the compile)

**104: 102 with the diagnostic filter statements of 94** (the group test through a flag and a fourth `trace` call: factor 1.0044; not
a source form). One change against 102. The coordinator's question: does 102 plus the factor leave only slots 96/100/104?
Calculated: `moving` test 2365 (cost 1312), segment arm 686, the block of the `TestSegment` calls 487 (edge of the failed first
`TestPoint`), blocks behind it by the estimate (front-hit block 89 or 90), capsule block 210, polygon case 59.
Prediction from the replay on 102's graph: **`GetBody()` stays in r1** (1312 is below 102's threshold 1316; in 97 the same factor gave
r2 because 98's threshold is 1309), so the lines at +0x632/+0x636/+0xdf8/+0xdfc and the pair in blocks 213/215 stay different.
Slots: b = 48, c = 21: r1752 88, pair 84, r135 82, so r135 comes right (slot 104) and r1752 and the pair stay exchanged (as in 97):
105 of 106 slots; the 8 chain lines of slot 104 go, the 6 of slots 96/100 stay. r9/fp in the edge search (4 lines) came right with
the factor in 96; expected here too. Chain comparison: about 24 lines (38 less 8 less 4, plus or minus the 3 lines of block 251).
If `GetBody()` comes out in r2 instead, the replay does not carry over to a changed head and about 8 lines are left.
Size 7916 to 7928.

Result of 104: 7916 bytes, 573 different lines, 270 neighbours, **105 of 106 slots, 32 lines in the chain comparison**. As predicted:
`GetBody()` stays in r1 (+0x632, +0x636, +0xdf8, +0xdfc), r135 is in slot 104, r1752 and the pair stay exchanged (6 lines), r9/fp in
the edge search are retail's, blocks 213/215 and 251 as in 102. Not predicted: the front-hit block rounds to 90, so `entry` costs 176
again and the six lines of block 89 at +0xc20 are different as in 97 (102 does not have them). **Answer to the coordinator's question:
102 plus the factor does not leave only the three slots.** The replay of round 60 carries over to a changed head (it called r1).

### What the windows are on a form with the pointer (calculated; `build/r68/grid2.py` is the model of r67 scanned jointly)

- Why 102 needs 2370 and 98 only 2360: in 102 the pseudo of `shapes[i]->GetBody()` for the first `TestSegment` (r822, 98: r821)
  conflicts with the vtable pointer r820. In 98 the label of the second empty `b2Vec2` stands between `xf` and the calls, so `xf` is
  computed in its own block and the body pointer dies there; in 102 `xf` is in the block of the calls, expand substitutes it into the
  call and the body pointer is loaded behind the vtable pointer. One conflict more keeps r822 uncolourable until after `moving`.
- `GetBody()` in r2 therefore needs one of: (a) `xf` in a block of its own in front of the calls (98's graph: `moving` at 2360, or
  `entry` at 160, which is the front-hit block below 89.5); (b) on 102's graph the `moving` test at 2370 or more, which the polygon
  case forbids (it must stay below 59.5: factor below 1.0049, the test below 2367) and which puts the estimate of the segment part
  at 480.
- The front-hit block is 0.1875 of the estimate of the segment part: below 89.5 it needs the estimate below 477.3. With the pointer
  estimate (69.83 percent) that is the `moving` test below 2357. So the factor of 94 and the pointer estimate do not go together
  (104 shows it); the pointer estimate fits the head of 90 as it is (2355: 476.9 and 89.4).
- Slots 96/100/104 at 2355: the pair needs 4c > 40 + b. With b = 47 (the estimate, not the edge 485) c must be 22: block 203 at
  219.5 or more, the vehicle flag at **52.51 percent or more** (the positive-opcode estimate against a call, 52.48, gives 219.4).
  With c = 21 (block 203 at 209.5 to 219.4) b must be exactly 43 (430 to 439), which is 63 percent for the segment part.
- Model (`python build/r68/grid2.py 105`, output `build/r68/grid2.txt`): all 106 slots at the head of 90 with the vehicle flag at
  51.23 or 52.48 only with the segment part at 63 to 64 percent; with the factor 1.0044 or the head of 88 and the vehicle flag at
  52.48 from 64.5 to 69.5 percent. No point has 106 slots with the vehicle flag at 50.

### Work item 2: what the pointer could be, and a pointer in the vehicle test (calculated, not compiled)

- The pointer must fold on every way: `dom1` threads a pointer test only where the value is an address of an object or a null
  constant. A loaded pointer (`shapes[i]`, 99) or `&body->xf` is not known to be non-null (`tree_single_nonzero_warnv_p` knows only
  declarations), so its test stays in the code; retail has none. That leaves addresses of locals (`&segment`, `&reversed`,
  `&frontNormal`, `&fraction`) and pointers that were dereferenced before (`info`, `this`). `&segment` is live in retail at this place
  in a slot ([sp, #72]: argument of the first `TestPoint` and of the first `TestSegment`); nothing in the listing separates the
  candidates.
- `b2Vec2 backNormal;` declared inside the segment part (which would give a constructor label there in a natural way) is refuted by
  retail's frame without a compile: `frontNormal` and `backNormal` are the only two 8-byte partitions (976 and 968, 968 used once).
  A variable of an inner scope does not conflict with the variables of the sibling scopes, and `partition_stack_vars` would join it
  with `otherNormal` or `destination`; so `backNormal` is declared in the scope of the `while` body.
- Vehicle test of the moving arm (flag block P = 418, block 203 = P * p, polygon case = P * (1 - p) * 0.2833, wanted p of 52.51 to
  54.8): a pointer in place of the flag gives 85 (355), with a call at the head of the capsule arm 69.83 (292), with a call at the
  head of the other arm 93.3; the null side 15, 30.2, 6.7. Nested tests without a flag give 124 (edge). Products of two tests:
  0.85 * 0.61 = 0.519, 0.73 * 0.72 = 0.526 (needs two integer tests and an `else` reached from both). Single estimates near the
  window: 51.23 (not-equal against a call), 52.48 (positive against a call; needs the `moving` test at 2357 or more, which the
  front-hit block forbids together with the pointer estimate). The range tests in front (pass rate 0.25; 0.355 with a call) only
  scale P and move the polygon case with it. **No pointer and no combination of 85, 71/29, 61/39 and 50 gives the window.**
  Retail's three tests (`GetBody()`, owner, `isVehicle`, then `GetBody()` again only behind a failed `isVehicle`) are what the
  present `&&` gives; a pointer local would also remove that second `GetBody()` test.

### Prediction of attempt 105 (written before the compile)

**105: 102 with one empty `b2Vec2` local as the first statement of the segment part** (`b2Vec2 unusedStart;`, the first of the two
locals of 98; inferred). One change against 102. Question it decides: can the block of the `TestSegment` calls have the estimate
(477) in place of the edge (485) with the pointer? Reason: in 102 `dom1` keeps the test block as the copy for the segment part and
merges the segment part into it (485). A constructor label at the head of the segment part cannot be merged (98 keeps such blocks
apart up to `pre`); the copy holds only a degenerate PHI, becomes a forwarder and is removed, and the labelled block keeps its own
frequency. The label block still holds the calls, so the pointer test keeps 69.8 percent at the profile pass.
Prediction: `040t.profile` as 102 (69.8/30.2, 477, 206); the block of the calls at 477 from the profile pass to `final_cleanup` and
in the allocator (r1752 weighs 87 in place of 88). No slot changes (87 > r135 81 > pair 80), so **the object code of 102**: 7916
bytes, 578 lines, 104 slots, 38 chain lines. `xf` stays in the block of the calls, so the conflict of r822 stays and `GetBody()`
stays in r1.

Result of 105: 7916 bytes, 578 different lines, 270 neighbours, 104 of 106 slots, 40 lines in the chain comparison. The frequencies
are as predicted: `python build/r67/trk.py tr105 "&backNormal, &reversed"` gives 477 in `040t.profile`, `mergephi2`, `vrp1`, `dom1`
and `final_cleanup`, and the allocator lists r1752 with 87 (`Slot 18`). **With a constructor label at its head the block of the calls
keeps the estimate of the pointer test.** The object code is that of 102 except two instructions: `mov r0, r8; mov r1, r9` at
+0x1722/+0x1726 (block 251, operands of one comparison exchanged; retail and 102 have r9, r8). Not predicted; the label takes no SSA
name itself, so the cause is the order in which `vrp1` hands out its names (not looked for).

### Prediction of attempt 106 (written before the compile)

**106: 105 with `xf` in a block of its own in front of the calls:** `b2Vec2 unusedStart; trace(RayTrace<int>::event);
const b2XForm& xf = ...; b2Vec2 unused;` and then the two `TestSegment` calls. Against 105 two statements with one purpose: the
second label separates `xf` from the calls (98's order, which is what gives r821 its 55 conflicts), and since the first block then
holds no call of its own, the empty late call stands in it so that the pointer test keeps 69.8 percent. Against 98 it is: the flag
as a pointer with nested tests, and the `trace` call moved from the head of the TestPoint arm to the head of the segment part.
Inferred statements: the pointer, two empty locals, three `trace` calls (98: two empty locals, three `trace` calls).
Calculated: profile as 102 and 105 (69.8/30.2; segment part 477, front-hit block 89, TestPoint arm 206, capping blocks 13); both
label blocks keep 477 to the end; expand computes `xf` in its own block, so the body pointer does not conflict with the vtable
pointer and the allocator's graph is that of 98 at this place. Replay on 98 (`whatif.py tr98 cost=r942:160`): with `entry` at 160
`&body->xf` is pushed in front of `moving`.
Prediction: **`GetBody()` in r2** (+0x632, +0x636, +0xdf8, +0xdfc) and the polygon case start (blocks 213/215) as in retail, with no
factor in the head; slots 136/140/144 right as in 102; slots 96/100/104 wrong as in 102 (r1752 87, r135 81, pair 80): 104 of 106;
no lines in block 89. Chain comparison about 20 to 26 lines (40 less 14; block 251 and r9/fp open). Size 7908 to 7916.
If this holds, everything that differs from retail in the insn chain is the three slots, that is one frequency: block 203 at
219.5 or more.

Result of 106: 7916 bytes, 578 different lines, 270 neighbours, 104 of 106 slots, 38 lines in the chain comparison. **The prediction
failed in its main point: `GetBody()` stays in r1.** What held: the profile (69.8/30.2, 477, 206), `xf` in its own block at expand,
and the allocator's graph of 98 at that place (a873 has 55 conflicts again, `moving` is pushed at 225 with 184 left, as in 98).
What did not hold, each read in the dumps:
- The replay on 98 with `entry` at 160 had promised r2. It is not `entry` alone: in 98 r340 and r342 (two temporaries with two
  references in the front-hit block) cost 208 and are pushed directly in front of `moving`; with the front-hit block at 89 they
  cost 192, get priority 5 and are pushed 30 places earlier, and `entry` then keeps priority 7. On 106's graph r2 comes with
  `moving` at 1309 (test at 2360), or with r340 at 208 (front-hit block at 90 or more) while `entry` stays at 160 (front-hit block
  below 89.5), which exclude each other, or with `entry` at 152 (`MV=490 python build/r68/whatif2.py tr106 cost=r340:208`).
  **So on the graph of 98 r2 needs the `moving` test at 2360, whatever the front-hit block has.**
- The block of the calls is at 485 again in the allocator (r1752 weighs 88), although the tree block of the calls has 477 up to
  `final_cleanup`. The late inlining of the empty call splits its block behind the label of `unusedStart`; the part with the label
  is empty and goes, the `xf` block then has no label, is merged into the kept copy of the test (485), and at expand the labelled
  block of the calls is merged into that one. The call would have to stand in front of the first label
  (`trace(...); b2Vec2 unusedStart; xf; b2Vec2 unused;`). Not compiled: it changes one weight (88 to 87) and no order.
- Block 251: the two `mov` of 105 stay exchanged; the `adds` pair of 102 is unchanged.

### The result of this visit in one place

| Attempt | Change | Size | Different lines of 3410 | Neighbours of 290 | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 102 | base, rebuilt unchanged | 7916 | 578 | 270 | 104 | 38 |
| 104 | 102 with the diagnostic filter of 94 (factor 1.0044) | 7916 | 573 | 270 | 105 | 32 |
| 105 | 102 with one empty `b2Vec2` at the head of the segment part | 7916 | 578 | 270 | 104 | 40 |
| 106 | 105 with `trace`, `xf`, a second empty `b2Vec2` in front of the calls | 7916 | 578 | 270 | 104 | 38 |

Total attempts: 106. Three of the six allowed attempts were used; for the other three no form was left that the calculation
supports. **98 stays the natural base and 102 the second form; nothing new is saved as a patch** (105 and 106 add inferred statements
and gain nothing). Sources and comparisons: `build/r37/tr104.cpp` to `tr106.cpp`, `.cmp`, `build/r62/cd_tr104.txt` to `cd_tr106.txt`;
their dump folders were deleted. Scripts of this visit in `build/r68` (untracked): `whatif2.py`, `m.sh` (slots, neighbours and chain
lines of one attempt), `grid.py`, `grid2.py` (output `grid2.txt`). The unit and the configuration were never changed.

**Why the pointer of 102 is not the last word (calculated, and 104 and 106 agree with it).** With M the `moving` test, e the
estimate of the segment part and the arm at 29 percent:
- r2 needs M of 2360 or more (graph of 98) or 2370 or more (graph of 102);
- the six lines at +0xc20 need the front-hit block below 89.5, which is M * 0.29 * e * 0.1875: with e = 69.83 that is M below 2357.2;
- the gap between the two is 0.1 percent. e would have to be 69.74 or less at 2360, and nothing in the predictor table lies
  between 52.5 and 69.83 for a flag or pointer test. 98's 71 percent is on the other side (front-hit block 91).
- the slots 96/100/104 need in addition the vehicle flag at 52.51 percent or more (c = 22 with b of 44 to 47) or the segment part
  at 63 percent (c = 21 with b = 43).
So three numbers are each a fraction of a percent off, in different directions, and the estimates of GCC 4.4 that a test can have
do not reach any of them. A statement that changes a frequency after the profile pass without a predictor is what is missing.

### New compiler facts (each read in the dumps of an attempt)

- A constructor label at the head of an arm keeps that arm's first block from being merged into the kept copy of a fully threaded
  test: the block keeps the estimate of the test (105: 477 in every tree dump and in the allocator).
- A call that is inlined late splits its block; a label in front of it in the same block is lost with the empty first part, and the
  rest of the block is merged upward (106).
- Expand substitutes a single-use address into the call that uses it only inside one tree block. `xf` in its own (labelled) block is
  computed in front of the load of the vtable pointer; in the block of the calls it is computed behind it. The difference is one
  conflict of the body pointer and decides whether `moving` needs 2360 or 2370 (102 against 98 and 106).
- The priority of `entry` depends on the two temporaries r340/r342 of the front-hit block: at 90 or more they are pushed directly in
  front of `moving`, below 90 thirty places earlier (106 against the replay on 98).
- The replay of round 60 (`irasim.py`) predicted the register of `GetBody()` correctly for a changed head (104). Its statements
  about a changed cost hold only with all other costs as in the dump it was run on (106).
- The stack frame tells the scope of an address-taken local: a variable of an inner scope shares its partition with variables of
  sibling scopes (`partition_stack_vars`); one that has a partition of its own next to a loop-scope variable is declared in the
  loop scope (`backNormal`, not compiled).

### Tools checked this visit

The diagnostic factor on the pointer base (104), a constructor label at the head of the arm (105), `xf` in a block of its own with
the call estimate kept (106), the push replay on the graphs of 98, 102 and 106, the allocator's slot list of 102, a pointer in the
vehicle test with every combination of 85, 71/29, 61/39 and 50 (calculated), products of two tests, the scope of `backNormal` from
the frame, the joint model scan over head, group test, vehicle flag and TestPoint flag with and without the two `trace` calls of
the range tests. Block order (work item 4) was not judged: no form of this visit has the frequencies right.

### Inferred statements

98 and 102 as before. 104 adds the diagnostic flag and `trace` call in the filter (not a source form). 105 adds `b2Vec2 unusedStart`.
106 adds `trace` at the head of the segment part and `b2Vec2 unused`. None of the three is a source claim.

### Next steps

1. Do not vary the estimate of the TestPoint test or the head any more on the pointer base: the windows for r2 and for +0xc20 do not
   overlap with 69.83 (gap 0.1 percent), and no estimate lies below it.
2. The smallest set of numbers that the model and the replays ask for, on the graph of 98 (`xf` in its own block): `moving` test
   2360 to 2366, estimate of the segment part 64.5 to 69.6 percent of the arm, block 203 at 219.5 or more with the polygon case
   below 59.5. Look for one cause that moves weight from the segment arm to the capsule arm behind the `moving` test (the split is
   29/71 now; 27.7/72.3 with the flag of 98 at 71.5 was the joint point of round 63), not for three causes.
3. If a form with the pointer is compiled again, write the empty call in front of the first label, or the block of the calls has
   the edge frequency again.
4. Block order after that.

## Update 2026-12-26 (r67-w2): divisions into late helpers (calculated), a pointer in place of the TestPoint flag, attempts 99 to 103

Total attempts: 103. Five of the six allowed attempts were used (99 to 103); for the sixth no calculated form was left. None matches.
**Attempt 98 stays the natural base** (retail's size, 560 lines, 275 neighbours, 101 slots). **Attempt 102 is saved as the second form**
([LevelObjectTestRay-attempt102.patch](LevelObjectTestRay-attempt102.patch), source `build/r37/tr102.cpp`, dumps `build/r37/tr102`): 7916
bytes, 578 different lines, 270 neighbours, **104 of 106 slots**, 38 lines in the chain comparison (98: 48). It has one inferred statement
(a pointer `crossed`) in place of two of 98 (the empty `b2Vec2` locals and the first `trace` call). 98 was rebuilt unchanged first (same
object file, md5 37babb61...; no attempt), 102 once more with `-fdump-tree-dom1-details-blocks` (same object file; no attempt). The unit
and the configuration were never changed. Scripts of this visit are in `build/r67` (untracked): `div.py`, `q.py`, `scan1.py`, `mgrid.py`,
`pb.py`, `trk.py`. The dumps of 99, 100, 101 and 103 were deleted; their sources and comparisons are `build/r37/tr<N>.cpp` and `.cmp`.

### Work item 1: divisions into helpers that are inlined late (calculated, `build/r67/div.py`)

`python build/r67/div.py NAME+NAME... ` (after `. build/r37/env.sh`, `PYTHONPATH=build/r59`; a trailing `-` drops the three `trace`
calls) takes the profile graph of 88 with the head of 90, as `s90.py` does, and changes it by GCC 4.4's rules for each division:
- inside a helper every edge that leaves its region is a return; the early return estimate (61 against the edge, so 39 percent) is
  combined with the estimate the branch already has (Dempster-Shafer; `continue` is 50 and drops out). Where both edges of a test
  return, the two cancel;
- a bool helper sends all its exits to one test of the result, 50/50 (39/61 if the caller's `continue` is itself a return);
- in the caller the call estimate (29) goes on the edge into a block that starts with the call: the `moving` test becomes 50/50 when
  the moving arm starts with a helper, the vehicle flag 29 for a capsule helper, 71 for a type switch helper, 50 for both, the sensor
  flag 29 for a heights helper, the TestPoint flag 50 or 29 for a helper of the `TestSegment` part;
- the frequencies are then rebuilt exactly (the emulation of `estimate_bb_frequencies` of round 59) and judged by the slot model and
  the block order model. The base is 99 slots and 274 neighbours in this model (98 itself has 101 and 275).

| Division (profile blocks of 88) | Slots | Neighbours | `moving` test | Block 74 | TestPoint arm | Blocks 204/216 | Capsule | Polygon |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| none (98) | 99 | 274 | 2355 | 485 | 198 | 12 | 209 | 59 |
| whole segment arm (94 to 227), `trace` kept | 90 | 255 | 2355 | 485 | 198 | 17 | 209 | 59 |
| whole segment arm, no `trace` | 87 | 249 | 2355 | 341 | 341 | 23 | 209 | 59 |
| segment arm without the update, bool (94 to 220) | 78 | 252 | 2355 | 485 | 198 | 17 | 209 | 59 |
| `TestSegment` part, bool (98 to 192), `trace` kept | 86 | 245 | 2355 | 341 | 341 | 22 | 209 | 59 |
| `TestSegment` part, bool, no `trace` | 70 | 241 | 2355 | 198 | 485 | 22 | 209 | 59 |
| TestPoint arm, bool (193 to 220), its two `trace` calls kept / dropped | 93 | 262 / 269 | 2355 | 485 | 198 | 17 / 13 | 209 | 59 |
| update (221 to 227) | 92 | 274 | 2355 | 485 | 198 | 12 | 209 | 59 |
| whole moving arm (228 to 297) | 64 | 233 | 2355 | 836 | 341 | 22 | 219 | 66 |
| range test of the moving arm, bool | 52 | 229 | 2355 | 836 | 341 | 22 | 294 | 83 |
| capsule part (243 to 258) | 60 | 257 | 2355 | 485 | 198 | 12 | 121 | 84 |
| capsule part and type switch, two helpers | 98 | 266 | 2355 | 485 | 198 | 12 | 209 | 63 |
| type switch from `else` on (259 to 297) | 78 | 259 | 2355 | 485 | 198 | 12 | 297 | 36 |
| type switch behind `GetBody()` (260 to 297) | 99 | 269 | 2355 | 485 | 198 | 12 | 209 | 49 |
| vehicle flag, capsule and type switch as one (238 to 297) | 99 | 266 | 2355 | 485 | 198 | 12 | 209 | 63 |
| polygon case (270 to 297) | 99 | 266 | 2355 | 485 | 198 | 12 | 209 | 59 |
| circle case (261 to 269) | 99 | 274 | 2355 | 485 | 198 | 12 | 209 | 59 |
| heights (63 to 92) | 48 | 227 | 1366 | 281 | 115 | 7 | 121 | 34 |
| everything behind the head (63 to 297) | 47 | 235 | 1366 | 281 | 115 | 10 | 180 | 54 |
| both arms from the `moving` test on (93 to 297) | 67 | 239 | 2355 | 485 | 198 | 17 | 311 | 93 |
| whole loop body (46 to 297) | 46 | 230 | 3295 | 678 | 277 | 24 | 435 | 130 |
| filter and head as `skipShape`, bool (46 to 62) | 57 | 227 | 4950 | 1019 | 416 | 26 | 439 | 124 |
| filter and sensor test, bool (54 to 62) | 66 | 225 | 4131 | 851 | 347 | 22 | 367 | 104 |
| filter alone, bool (54 to 57) | 95 | 244 | 2066 | 425 | 174 | 11 | 183 | 52 |

Combinations (segment arm with TestPoint arm, moving arm with capsule part and with type switch, segment arm with moving arm) are no
better than their parts (57 to 90 slots). **No division puts block 74 at 467 to 479 or the capsule block at 220 to 229 with the rest in
place.** The reason is general: a helper moves every `continue` of its region from 50 to 39 percent and its call moves an edge to 29 or
50, steps of ten percent and more, while the two windows are 2 to 5 percent away. The three `trace` calls do not become unnecessary:
the TestPoint arm as a helper explains the first one only and puts blocks 204/216 at 13 or 17. The whole moving arm reaches the capsule
window by accident (219: the range tests pass 37.2 percent), but its call makes the `moving` test 50/50 and the segment arm 1177.

Parameters (work item 2): every division except the circle case needs `closest`, `sloped`, `fraction`, the normals, `obstacle`,
`polygon` and the heights by reference, 6 to 16 parameters. Attempt 103 measured what that does (below): the frequencies came out as
calculated, the names did not survive. Retail's 106 slots therefore do not allow a helper that takes loop-wide scalars by reference.

### Work item 3: a form for window A (calculated, then attempts 99 to 102)

- `python build/r67/q.py "97>98=6983"`: the TestPoint flag at 69.83 percent in place of 71 gives 102 slots in the model (slots 136 to
  144 right), block 74 at 477, front-hit block 89, TestPoint arm 206. 69.83 is the Dempster-Shafer value of the pointer estimate (85)
  against the call estimate (29): `info->owner` in front of `getBoundingBox` has it in every form. The flag has it when it is a
  pointer and the segment part starts with the `TestSegment` calls. This needs no `trace` call and no empty `b2Vec2`.
- On top of it one more estimate gives 105 slots in the model with only r1752 wrong (`BASEOV="97>98=6983" python build/r67/scan1.py`):
  the head of 88 in place of the head of 90, or a range `continue` of the moving arm at 48.8, or the vehicle flag at 51.2. The capsule
  block at 222 puts r1752 and r135 right but moves `minBottom`, `low` and `D.7538`, as round 64 said.
- Attempts 99 to 102 are four spellings of that pointer; each was predicted, and each failure named a rule (results below).
  **What window A really is, after 102:** the model treated the first block of the segment part as frozen at the estimate of the flag.
  It is not: after a fully threaded test that block has the frequency of one incoming edge (485, the failed first `TestPoint`, in 98
  and in 102 alike). Only the blocks behind it follow the estimate. So block 74 below 480 needs the edge of the first `TestPoint`
  below 70.1 percent of the arm, or the arm (683) below 675, and no estimate of the flag changes it. The slots 136 to 144 need the
  estimate of the flag, and 102 has them.

### Attempts of this visit

| Attempt | Change | Size | Different lines of 3410 | Neighbours of 290 | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 98 | base, rebuilt unchanged | 7908 | 560 | 275 | 101 | 48 |
| 99 | pointer set from `shapes[i]` behind the calls | 7924 | 686 | not comparable | not comparable | - |
| 100 | pointer set from `shapes[i]` in front of the calls, `&&` | 7916 | 614 | 270 | 102 | 74 |
| 101 | pointer `&segment`, `&&` | 7916 | 614 | 270 | 102 | (object code of 100) |
| 102 | pointer `&segment`, nested tests | 7916 | 578 | 270 | 104 | 38 |
| 103 | 98 with the circle case as a static function (control) | 7900 | 716 | 275 | 98 | 183 |

### New compiler facts (each read in the dumps of an attempt)

- A test of a pointer PHI against null has the pointer estimate (85) also when the PHI holds a flag; against a block that starts with
  a call it gives 69.8 (99 to 102, exactly as calculated).
- `vrp1` threads only conditions of integral type; a pointer test waits for `dom1`.
- A load behind a virtual call from an array whose address escaped is not redundant and not known to be non-null (99).
- When all incoming edges of a test are threaded, the test block is kept as the copy for the target of its first predecessor and gets
  the frequency of the incoming edge handled last (the first predecessor of that group); the arm is merged into it. A copy made for
  another target gets the sum of its edges and is merged with the arm as well when it is the arm's only predecessor (100, 101: 584).
  The estimate of a threaded test survives only in the blocks behind the first block of each arm.
- A test that is folded (not threaded) gives its arm the frequency of the test block (100).
- A `&&` of two calls is threaded in `vrp1` into one forwarder for the joined ways; nested `if`s of single calls make no flag and give
  the PHI one argument per edge (101 against 102).
- A file static helper with one caller and about 55 insns is inlined after the profile pass (103). Scalars of the caller passed to it
  by reference get new names: in 103 the zero stores and the copies at the head of the shape loop change (135 more chain lines in
  blocks 31 to 71, the slots of `closestNormal` move), with every frequency as before.
- The push order replay of round 65 (`wi.py`) reproduces 105 of 406 pushes of 98; its statement that `entry` at 160 gives r2 was
  wrong (102 has `entry` at 160 and r1).

### Tools checked this visit

Helpers inlined late in every size from the circle case to the whole loop body (table), bool against void helpers, a pointer result
in place of a bool (new, 99 to 102), `&&` against nested tests with calls (101 against 102), labels of inlined constructors (removed
in 99 to 102), the predictor table on every two-way branch of the loop body on top of the pointer flag (`scan1.py`), the head as a
free factor with the three flags (`mgrid.py`).

### Inferred statements

98 as before. 102: `RayTrace`/`trace` (two calls in front of the range `continue` of the TestPoint arm), `getPolygonShape`, `onSlope`
in both places, the vertex count in front of the edge search, and new the pointer `crossed` (`const b2Segment* crossed = &segment;`
set to 0 when both `TestPoint` calls succeed). The empty `b2Vec2` locals and the `trace` call at the start of the TestPoint arm are gone.
103's `testCircleShape` is a control experiment, not a source claim.

### Next steps

1. Three things are left, and they are separate now: (a) slots 96/100/104: the first block of the segment part below 480 (the edge of
   the failed first `TestPoint`, 485) together with the capsule block at 220 to 229; (b) `GetBody()` in r2: `moving` pushed with
   priority 7, which needs its test at 2360 or more (2355) or one allocno more pushed in front of it; (c) block order.
2. For (a) do not vary the estimate of the TestPoint flag any more; vary what sets the frequency of the edge of the first `TestPoint`
   (the arm entry 683, or the 71 percent that the second call's block gives it).
3. Do not divide the function: every piece larger than the circle case moves frequencies by ten percent or more, and the circle
   case alone already costs the names (103).
4. If 102 is taken as base, its capping blocks are at 13 (TestPoint arm 206); the two remaining `trace` calls were fitted to an arm
   of 198 and can be fitted again (model: `q.py "97>98=6983,..."`).


### Prediction of attempt 99 (written before the compile)

**99: 98 with the result of the two `TestPoint` calls kept as a pointer.** `b2Shape* crossed = 0; if (!TestPoint(p1) || !TestPoint(p2))
crossed = shapes[i]; if (crossed) { segment part } else { TestPoint arm }`. The two empty `b2Vec2` locals around `xf` (their constructor
labels kept the `TestSegment` calls out of the first block of the segment part) and the first `trace` call (start of the TestPoint arm) are
removed. One inferred statement replaces two. Reason: the test of a pointer PHI against null has the pointer estimate (85 percent, seen at
the test of `getPolygonShape` in `040t.profile` of 98, block 319), and the first block of the segment part now holds the `TestSegment`
calls, so the call estimate (29) stands against it: 0.85 * 0.29 / (0.85 * 0.29 + 0.15 * 0.71) = 69.83 percent for the segment part in
place of the 71 that the `trace` call gave. The flag test in front (50/50) and the block of `crossed = shapes[i]` rejoin in front of the
pointer test, so nothing else changes at the profile pass; jump threading later removes flag and pointer and leaves the two arms with the
frequencies of the pointer test.
Calculated (`python build/r67/q.py "97>98=6983"`, model of 88 with the head of 90): block 74 at 477 (485), front-hit block 89 (91), `useMesh`
test block 358, TestPoint arm 206 (198), capping blocks 204/216 at 13 (12), join in front of `if (onSlope)` 314 (316); nothing in the
moving arm changes (capsule block 209, polygon case 59).
Prediction: slots 136, 140 and 144 become retail's (r1189, r1747, `useMesh`), so 104 of 106 slots; slots 96/100/104 stay wrong (window B
is not touched); `GetBody()` of the polygon case in r2 and the pair at +0xc20 as in retail (`entry` at cost 160, replay of round 65);
neighbours fall by about 5 (model 274 to 269; 98 has 275) because the capping blocks round to 13; chain comparison about 13 to 20 lines
(98: 48). Size 7908 to 7920.
Open: the pointer PHI and the threading of two tests in place of one take other SSA names in `vrp1`; r9/fp in the edge search (right
only in 96 and 97) and the copies at +0x480 may move.
Result: 7924 bytes, 686 different lines. **The profile is exactly as calculated** (`040t.profile` of `tr99`: pointer test 69.8/30.2, segment
part 477, TestPoint arm 206, `useMesh` test block 358, capping blocks 13, join 314). But the pointer test stays in the code (+0x9ba
`ldr r0, [r6]; cmp r0, #0; bne`): `crossed = shapes[i]` stands behind the virtual `TestPoint` calls, the array has escaped to
`b2World::Query`, so the load is not redundant and its value is not known to be non-null. The extra test moves the frame, so slots and
neighbours of this form say nothing (45 of 106 slots in place). The prediction of the frequencies held; the prediction of the code did not.

### Prediction of attempt 100 (written before the compile)

**100: 99 with the pointer set in front of the calls:** `b2Shape* crossed = shapes[i]; if (TestPoint(p1) && TestPoint(p2)) crossed = 0;
if (crossed) {...}`. One change against 99. Reason: the load now is the load of the first `TestPoint` call (FRE joins them), that value
is dereferenced for the vtable, so `vrp1` knows it is not null and threads the pointer test away on the way of the flag's false edge;
on the other way the PHI argument is the constant 0. At the profile pass nothing changes against 99: the flag block has 50/50 (the
block of `crossed = 0` holds no call), the pointer test 85 against the call.
Prediction: the profile of 99; no test of `crossed` in the code; then what was predicted for 99: slots 136/140/144 right (104 of 106),
`GetBody()` in r2, the pair at +0xc20, neighbours about 270, size 7908 to 7920.
Result: 7916 bytes, 614 different lines, 270 neighbours, 102 of 106 slots. The profile is that of 99 and the test of `crossed` is gone
from the code, but the block of the `TestSegment` calls ends at **584**, not 477 (`python build/r67/trk.py tr100 "&backNormal, &reversed"`:
477 up to `dom1`, 584 in `final_cleanup`). Cause, read in `064t.vrp1` and `075t.dom1`: `vrp1` threads the flag test only and does not
know the loaded pointer to be non-null on the edge into the pointer test; `dom1` threads the edge with the constant 0 alone, which
subtracts that way from the test block (683 - 99 = 584) and leaves the test with one predecessor; a later pass folds the test and
merges the segment part into that block, which gives it the frequency of the block (584), the true frequency of the way. So r1752
weighs 98 and takes slot 92 (wrong slots: `D.7534`, `low`, r1752, r135). Neighbours as predicted; the slots and block 74 not.
**New fact: a test that is folded takes the frequency of its predecessor; only a test whose incoming edges are all threaded leaves
the estimated (frozen) frequencies on its successors.**

### Prediction of attempt 101 (written before the compile)

**101: 100 with the address of a local as the pointer:** `const b2Segment* crossed = &segment; if (TestPoint(p1) && TestPoint(p2))
crossed = 0; if (crossed) {...}`. One change against 100. Reason: both arguments of the pointer PHI are then invariants (`&segment`,
0), so the jump threading of `dom1` (or of `vrp1`) can decide the test on both incoming edges and removes the test block; its two
successors keep the frequencies of the profile pass (477 and 206), as the successors of the bool flag do in 98 (485 and 198).
The profile pass is unchanged against 99 and 100: `&segment` against null is a pointer comparison.
Prediction: the block of the `TestSegment` calls at 477 in `final_cleanup`, the TestPoint arm at 206; no test of `crossed` in the code;
slots 136/140/144 right, 96/100/104 wrong (104 of 106); `GetBody()` in r2 and the pair at +0xc20; neighbours about 270; size 7908 to 7920.
Result: 7916 bytes, 614 different lines, 270 neighbours, 102 of 106 slots: the object code of 100. The test is threaded on both edges
in `dom1` as predicted, but the block of the `TestSegment` calls is again at 584 (`trk.py`: 477 in `vrp1`, 584 in `dom1`). Cause: `vrp1`
threads the `&&` flag first and leaves one forwarder block that collects both ways of "outside" (485 + 99 = 584) in front of the pointer
test; when `dom1` threads that edge the segment part has this forwarder as its only predecessor and is merged into it. The prediction
was wrong for a second reason of the same kind: **a block that is merged into its only predecessor takes that block's frequency.**
In 98 the bool flag has the three edges of the two `TestPoint` tests as predecessors, each is threaded on its own, and the segment part
keeps two predecessors and its estimate.

### Prediction of attempt 102 (written before the compile)

**102: 101 with the two `TestPoint` tests nested in place of `&&`:** `const b2Segment* crossed = &segment; if (TestPoint(p1)) { if
(TestPoint(p2)) crossed = 0; } if (crossed) {...}`. One change against 101. Reason: a single call in an `if` makes no flag, so the
pointer PHI gets its three arguments straight from the edges of the two `TestPoint` tests (`&segment`, `&segment`, 0), as the bool flag
of 98 does. The threading then gives the segment part the two `TestPoint` blocks as predecessors; nothing is merged and the estimates of
the pointer test stay (477 and 206). Profile pass: the first test keeps the call estimate against the block of the second call (29),
the second test has 50, the pointer test 69.8.
Prediction: the block of the `TestSegment` calls at 477 from the profile pass to `final_cleanup`; then what was predicted for 99.
Result: 7916 bytes, 578 different lines, 270 neighbours, **104 of 106 slots**, 38 lines in the chain comparison (98: 48). Slots 136, 140
and 144 are retail's, 96/100/104 stay wrong, neighbours as predicted. Two points of the prediction failed:
- The block of the `TestSegment` calls ends at **485**, not 477 (`trk.py`: 477 up to `vrp1`, 485 from `dom1` on); the blocks behind it
  keep the estimates (`useMesh` test block 358, front-hit block 89). Cause, from `-fdump-tree-dom1-details` (`tr102d`, 102 rebuilt
  unchanged, same object file): `dom1` threads all three incoming edges of the pointer test ("Threaded jump 81 --> 82 to 340",
  "80 --> 82 to 82", "79 --> 82 to 82"). When every incoming edge is threaded, GCC keeps the test block itself as the copy for the
  target of its first predecessor and sets the block's frequency to the frequency of the edge it redirects (the last one handled is
  the first predecessor of that group, here the failed first `TestPoint`: 683 * 71 percent = 485); the segment part is then merged
  into it. So the frequency of the first block of an arm behind a fully threaded test is the frequency of one incoming edge, not the
  estimate of the test; only the blocks further down keep the estimate. `vrp1` does not thread tests of pointers at all (it looks for
  conditions of integral type only), which is why this test waits for `dom1`.
- `GetBody()` of the polygon case stays in r1 and the pair at +0xc20 stays wrong although `entry` (r942) has the cost 160 as
  intended (`178r.ira` of `tr102`: push 269, priority 7). The replay of round 65 that promised r2 for this cost reproduces only the
  first 105 of 406 pushes of 98 (`python build/r65/wi.py tr98 1281 cost=r942:160` prints "validate prefix 105 of 406"), so its
  statement about `entry` was not reliable. `moving` is still pushed with priority 6 (cost 1304) in front of r1281; r2 needs the
  priority 7 of 97 (cost 1309 or more, the `moving` test at 2360 or more) as the updates of r59 and r62 say.
What 102 shows: the three slots 136 to 144 follow the estimate of the blocks behind the `TestSegment` block (358 in place of 364), and
the 69.8 percent of a pointer test against a call is the first source form that gives it. It replaces two inferred devices by one.

### Prediction of attempt 103 (written before the compile)

**103: 98 with the circle case of the moving arm as a file static function with one caller** (`testCircleShape(shape, capsule,
fraction, closest, circleObstacle, obstacle)`, the last four by reference). A control experiment for the division idea, on the base
of 98, not a candidate. Reason for this piece: of all divisions calculated (table below) it is the only one that changes no
frequency a slot or the block order depends on (model: 99 slots and 274 neighbours with and without it; only the update block of the
circle case goes from 30 to 37, since the skip of the update is an early return), so whatever changes in the code comes from the
late inlining itself: `closest` and `obstacle` are addressable until the helper is inlined, and the late scalar replacement and PRE
then give them new names (finding of round 63 in AddCollisionShapes).
Prediction: the helper is inlined late (about 55 insns by GCC's count, border 36), retail's code for the circle case (no call
remains); the profile of 98 except the circle update block. Not predictable with the tools: the SSA names. If the helper has no
effect beyond the frequencies, 101 slots, 275 neighbours and 48 chain lines stay. Expected from round 63: clearly worse, because
`closest` is live through the whole loop and its PHIs get new versions.
Result: 7900 bytes, 716 different lines, 275 neighbours, 98 of 106 slots, 183 lines in the chain comparison (98: 48). The helper is in
`040t.profile` as a call and gone in `final_cleanup`: inlined late, as predicted. Neighbours are those of 98, so the frequencies are as
calculated. The names are not: 135 more chain lines, nearly all in blocks 31 to 71 (the zero stores and copies at the head of the shape
loop and the tests behind it), and the slots of `closestNormal$X/Y/Z` move (r235 has 7 references in block 31 now). The expectation from
round 63 held. **A helper that takes loop-wide scalars by reference is refuted for this function**, whatever its frequencies.

## Update 2026-12-26 (r65-w3): the reference counts measured against retail's listing (they are equal), no compile

Total attempts: 98. **No attempt was used this visit.** Attempt 98 stays the natural base and 97 the diagnostic. Nothing of the function
was compiled; the dumps of `build/r37/tr98` and `tr97` (saved forms) were read. One test program that is not a form of any game function
was compiled for the `goto` predictor (`build/r65/g1/g.cpp`). The unit and the configuration were never changed. Scripts of this visit
are in `build/r65` (untracked): `slotcnt.py`, `refs.py`, `push.py`, `wi.py`, `o3.py`, `ties.py`.

The question of this visit was the reverse of the last two: are the frequencies right and the numbers of references wrong? The answer
is no, and it is a measurement, not a calculation.

### Idea 1: references of the slots 96/100/104 (measured)

- `python build/r65/slotcnt.py tr98` (after `. build/r37/env.sh`) counts the `str` and `ldr` of every `[sp, #N]` in retail and in 98
  and pairs the slots through the exact block pairing. **Every slot has the same number of stores and loads in retail and in 98, in the
  same blocks**, the five misplaced ones included. The two lines it prints are the outgoing argument words at `[sp, #0]` and one load of
  slot 48 that is paired with a far load, not differences.
- The pair r1184/r1188 (`(R * v).x` and that sum plus `position.x` of the first `b2Mul`): retail 0x2a02ae `str`, 0x2a02d6 `ldr`,
  0x2a02e0 `str`, 0x2a0354 `ldr`, all in the block 0x2a0288 to 0x2a0368 (block 203); ours +0x6ba, +0x6e2, +0x6ec, +0x760. Two
  references each in both. That block has two ways in (the loop exit through the edge block 0x2a0284 and the skipped loop from
  0x2a11f6); no other branch of the function enters the capsule arm.
- r1752 (`&reversed`): in `164r.dce` of 98 it is set once (insn 827, `sfp - 300`), three stores go through it (`p1.y`, `p2.x`, `p2.y`
  at +4, +8, +12) and `p1.x` is stored through the frame directly; the fifth reference is the stack argument of the back-hit
  `TestSegment`. Retail is the same insn for insn: 0x2a0054 to 0x2a0058 builds the address in r1, 0x2a005c, 0x2a0068 and 0x2a006a
  store through r1, 0x2a0066 is `str r6, [sp, #700]`, 0x2a0064 stores the address and 0x2a05d8 loads it. All of it stands in front of
  the copied count test (0x2a006c), so the four references have the frequency of the `while` body (100) in both.
- r135 (the PIC register): one store and seven loads in both, in the same blocks.
- The allocator's own list (`Slot N (freq,size)` in `178r.ira`) gives for 98: r1752 88, r135 81 (61 + c, not 62 + c), the pair 80.
  The order rule was read again: after the slots are shared the sets are numbered a second time in the order of the first sort, so a
  set of two pseudos of 40 each always has a higher number than a single pseudo of 88, and an equal sum goes to the single pseudo. The
  inequality of round 64 is therefore strict: 4c > 40 + b and 40 + b > 61 + c. With b = 48 that needs c of 23 to 26, with c = 22 it
  needs b of 44 to 47, with c = 21 it needs b = 43.
- **No spelling of the list changes a count**: the capsule from two locals or in place, `GetXForm()` against `xf`, `reversed` by a
  constructor, a reference to it, the start values of `front`, `back` and `circleRadius` all end in the same scalars after scalar
  replacement, and retail shows the same instructions as 98 at each of these places. A count that differs from 98 would have to
  leave no instruction (a move between two pseudos that share a slot, or an insn that reload deletes); nothing in the listing can
  show one, and no spelling known here makes one. Not compiled: the prediction for each is the object file of 98.

### Idea 2: `moving`, `&body->xf`, `entry`, `slopedIsTop`, `low` (measured and replayed)

- `moving` (r490, slot 56) has three tests in `164r.dce`: line 1056 (the capsule set-up), line 1148 (the shape loop) and line 1478
  (behind the loop). It has **one** reference in the loop region, and its cost is 8 times a tenth of the frequency of that test less
  576 (1304 = 8 * 235 - 576); the 8 is the cost of one load, not a count. Retail loads slot 56 four times (0x29fe96, 0x2a01cc,
  0x2a03ac, 0x2a058c) and 98 does the same (+0x2a2, +0x5d8, +0x7b8, +0x998): the test of the loop is copied by the block reordering
  pass behind the allocator in both. No second test, flag or copy shows in retail.
- A second reference of `moving` in a block of the loop with a frequency of 10 to 239 would give the priority 7. Retail has no such
  instruction.
- The replay (`python build/r65/wi.py tr98 1281 cost=r942:160`, the push order model of round 60 on 98; the positions of the base run
  equal the dump: `moving` at push 225, r1281 at 267) confirms round 60 for 98: with `entry` (r942) at 160 in place of 176,
  `&body->xf` is pushed in front of `moving` and `GetBody()` gets r2. `entry` has three references (its set and the two comparisons),
  9 + 9 + 4 tenths; 160 needs the front-hit block below 90. `low` at 272 or `moving` at 1312 do the same; 168 for `entry` does not.
- r1281 has two references in the block of the polygon's `TestSegment` in both; `GetXForm()` against `xf` changes names only.

### What the two ideas leave: two frequencies, written without the factor

On the base of 98, with no diagnostic statement:

- **A: the block with both `TestSegment` calls (block 74) at 450 to 479** (485 now). One cause gives three things at 479 or less:
  the front-hit block below 90 (`entry` at 160, so `GetBody()` in r2; the pair at +0xc20), the `useMesh` test block below 360 (r483
  at 39, behind r1189 and r1747: slots 136 to 144), and b of 47 or less. Once c is 22 the shared slot of `D.7538` and `low` needs
  `low` one unit lower as well. Model of round 60 (`build/r60/s90.py`, base of 88 with the head of 90): the TestPoint flag at 69.8
  or 70 percent gives the three slots at 40; with the vehicle flag at 52.7 percent (capsule 220) it leaves only `minBottom`, `low`
  and `D.7538`; the flag at 66 percent (block 74 at 451) gives all 106 slots but 244 neighbours, because the TestPoint arm grows.
  So the reduction has to come from in front of the flag (the `moving` split of round 63, block 74 at 467 to 473), not from the flag.
- **B: the block behind the vehicle's shape loop (block 203) at 220 to 229** (209 now) with the polygon case below 59.5.
- The factor 1.0044 of 97 is not needed for `GetBody()` when A holds.
- The nearest value of the predictor table for B is the positive-opcode estimate against a call, 52.48 percent: 219.4 of the 418 of
  the flag block, one half unit short; it reaches 220 when the `moving` test is at 2363 or more. No test of retail's vehicle
  condition is an integer comparison with `> 0`, so it has no source form.
- For A the estimate of a pointer test with a call (69.8 percent in place of 71) on the flag would give 477, but the TestPoint arm
  then has 206, its capping blocks round to 13, and `low` stays one unit too high.

### Idea 3: the three `trace` calls, one by one (profile dump of 98)

- The call at the start of the arm puts the call estimate on the false edge of the TestPoint flag: 71 percent for the segment part
  (block 74 at 485), 29 for the arm (198). Without it the flag has 50: block 74 at 341 (b = 34), which moves r1752, r1791, r1792,
  `low` and r483 and the order of the two arms.
- The call in front of each range `continue` puts 29 percent on the first term of that `||` (the block of the call is dominated by the
  first test only; the second term keeps 50). The pass rate is 0.71 * 0.5 = 0.355 per side: 35, then 23 for the capping call and 12
  for the block behind it. Without the call of one side that side has 25, 16 and 9. These blocks weigh 1 to 3 in the allocator, so
  each of the two calls decides block order and the weights of the capping blocks of its own side, not the three slots.
- None of the three depends on a reference count, since the counts are equal. They stay inferred.

### Idea 4: the else arm of `ground > closest` (block 294)

The block behind the loop has exactly 100, the `moving` test there 50/50 (no arm starts with a call), the join in front of
`ground > closest` exactly 50 and the comparison no estimate (a float comparison is kept in a temporary and tested against zero, so
no opcode estimate applies): 25.0 for each arm, and nothing to round. Retail falls through into the then arm (0x2a0bfa `beq` to
0x2a0c82), as ours. The two exchanged blocks 11 and 16 are the `else if (step.X > 5.0f)` and `else if (step.Y > 5.0f)` arms of the
bounds, also exactly 25.0 each. So this is the order of equal keys in the heap, which follows what was inserted before; one unit on
block 294 is one of several changes that reorder the heap, not a property of that test. No spelling.

### New compiler facts

- The predictor table of this compiler has a `goto` entry, but the C++ front end does not apply it: a `goto` out of an `if` leaves
  "no prediction" (test program `build/r65/g1/g.cpp`). `continue` is applied and is 50 percent.
- The allocator dump lists the weight of every spilled pseudo and the sharing of slots directly (`Slot N (freq,size)`); it need not be
  modelled.

### Tools checked this visit

Reference counts per slot and per block against retail (new, equal), hidden references (no spelling), a second test of `moving`
(none in retail), the `goto` predictor (not applied), the tie rule of the slot order (strict), the push order replay on 98, the
Dempster-Shafer values next to the two windows.

### Next steps

1. Do not look for reference counts again: they are equal in every slot.
2. The two windows A and B above are the whole distance between 98 and retail's instructions; block order can be judged after them.
3. If a form is found that puts block 74 at 467 to 479 with the TestPoint arm unchanged, compile it even without B: by the replay
   and the model it gives `GetBody()` in r2, the pair at +0xc20 and slots 136 to 144 with no diagnostic statement, and leaves the
   six instructions of slots 96/100/104.

## Update 2026-12-26 (r64-w2): the border term calculated, the slot inequality in whole numbers, no compile

Total attempts: 98. **No attempt was used this visit.** Attempt 98 stays the natural base and 97 the diagnostic. 98 was rebuilt unchanged
with `-fdump-rtl-ira-blocks -fdump-rtl-dce-blocks` (tag `tr98b`; the object file is identical, md5 37babb61...; no attempt); its dumps
were deleted afterwards. The unit and the configuration were never changed. Scripts of this visit are in `build/r64` (untracked):
`border.py`, `pb.py`, `bb.py`, `g.py`, `e1.py`, `e3.py`, `o1.py`, `o2.py`. Every form that the three work items name was calculated,
and none reaches the windows, so no form was justified; the reasons are below, with what the next visit can still vary.

### Work item 1: the border term of the spill cost (calculated from the allocator's own graph)

- Numbering: the regions of `178r.ira` use the block numbers of `164r.dce` (in front of the allocator), not those of `192r.dce` or
  `193r.bbro` (reload renumbers). With `-fdump-rtl-dce-blocks` the graph of `164r.dce` can be read. Region `Loop 2` is the shape loop:
  header bb33 with the predecessors bb32 (preheader, 100 percent) and bb246 (latch); one exit, bb245 to bb248, 1 percent, marked
  `loop_exit`; bb31 holds the copied test `count > 0` (99 percent to bb32, 1 percent to bb247). `Loop 1` is the `while` loop.
  The "blocks behind the loop" that the last update saw in the region (bb244 to bb246) are the latch test and the latch.
- Formula, checked against every allocno of the region that was pushed as a potential spill (`build/r64/border.py` prints the groups):
  cost = memory cost less **32 * (R(entry) + R(exit))** when the allocno of the parent region is spilled, where R(x) is the sum of the
  edge frequencies divided by 10, rounded down, and at least 1; an edge counts only if the pseudo is live on it. 33 allocnos have
  576 = 32 * (9 + 9) (live at entry and exit), 12 have 320 = 32 * (9 + 1) (live at entry only; the exit term is the minimum 1). The
  factor is 32, not 8 as the last update assumed. The `while` loop confirms it: `moving` there has 160 = 32 * (4 + 1).
- The two edges: entry bb32 to bb33 has 99 (the block in front has 100, the copied test passes 99 percent), exit bb245 to bb248 has
  99 (9900 * 1 percent). Both give R = 9.
- One unit less is 32, so `moving` would cost 1336 (priority 7), not 1312 (1312 is what 97 has from the test at 2365). Replay
  (`border.py`): with the entry edge one unit lower `&body->xf` (r1281) is pushed in front of `moving` and nothing else changes in
  the push order that `moving` alone at 1336 does not change; with the exit edge one unit lower two more allocnos change places early
  (r483 and r1754 at push 27).
- **What would change it by one unit, and why no natural form does:**
  - Entry edge below 90: the copied test `count > 0` would have to pass less than 91 percent. It has the estimate of the loop exit,
    1 percent: the guessed iteration count comes from the array bound of `shapes[100]` and is capped at 100
    (`PRED_LOOP_ITERATIONS_GUESSED`, a first-match predictor, so no second estimate is combined with it). The block in front is fixed at
    100: the loop test is the most frequent block (10000) and the frequencies are scaled to it.
  - Exit edge below 90: the latch test would have to stay below 9000, i.e. a tenth of the iterations would have to leave another way.
    That is a second exit, which adds to the term.
  - A `return` or `break` in the loop, a second exit in the loop condition (`shapes[i]` against null as in West Coast Hustle): each adds
    an exit edge; two exits also lose the guessed count (9 percent divided by the exits), which puts the code outside the loop at 9 times
    its frequency. Retail's listing has one count test in front (0x2a006c, `cmp r0, #0; bgt`, the other way is the far block 0x2a1aa4)
    and the latch test twice (0x2a0100, 0x2a03a2), as ours.
  - `if (count > 0)` written in the source, or `do ... while (++i < count)` (by reasoning from the passes, not compiled): the copied
    test is folded later and the entry edge has 100, R = 10, the term 608 (one unit more, the wrong way); `do ... while` also raises
    every block of the loop by 1.0101 (`moving` test 2379, outside the window 2360 to 2366).
  - The code in front of the loop at 99 in place of 100 (model: exit estimate 0.99 to 0.90 percent): slot 100 comes right together
    with the `moving` test at 28.5 percent, but `travelled`, `direction`, r1750 and others leave their slots (94 to 100 of 106). So the
    blocks of the `while` body must stay at 100.
  **The border term is 576 for every form with this loop. It is not a lever.**

### Work item 2: edges in place of estimates (calculated)

- Slots 96, 100 and 104 in whole numbers. Retail has, in this order, the shared slot of r1184 and r1188 (two temporaries of the capsule
  arm, two references each in final block 203, the block behind the loop over the body's shapes), r1752 (`&reversed`: four references
  in block 30, one in block 74) and r135 (62 from blocks outside, one reference in block 203). Ours has r1752, r135, the pair. With
  c = tens of block 203 and b = tens of block 74 retail needs 4c > 40 + b and b > 22 + c: **c = 22 and b = 45, 46 or 47** (block 203
  at 220 to 229, block 74 at 450 to 479; the lower end 450 also comes from r1791 and r1792 in slots 80 and 84). c = 21 has no solution
  (b at most 43 and at least 44); c = 23 breaks slots 32 to 52. The model agrees (`build/r64/e4.py`: block 203 at 220 to 229 with
  block 74 at 450 to 479 puts r1752 and r135 right).
  The slot of `D.7538` and `low` (3c + weight of `low`) must stay below `minBottom` (100), which needs the segment part about 6 percent
  lower when c is 22.
- Block 203 is the flag-true edge of `GetBody() && info->owner && isVehicle(info->owner)`; the polygon case is a third of 85 percent of
  the other edge and must stay below 59.5 (r1281). Together: the flag at 51.2 percent or more, or 52.6 with the flag block at 418.
  Spellings calculated at the profile pass (flag block 418): the present one 209 and 59.2; `if (GetBody()) { if (owner && isVehicle) ...
  else ... }` 178; `if (!GetBody()) continue;` in front 178; the vehicle part as a `bool` in front 178; three nested tests with the type
  switch behind 124; `continue` at the end of the capsule arm and a second `if (GetBody())` as the present one. **A flag test has no
  estimate, so 50 percent; no spelling with the call in the condition gives more than 209.** A block gains frequency after the profile
  pass only by a merge into a more frequent predecessor; block 203 stands behind a loop and cannot merge.
- Retail's listing of the moving arm: `GetBody()` null goes to the `continue` (0x2a022c), `owner` null to 0x2a09f8 (the type test, with
  the shape kept in sl), `isVehicle` false to 0x2a09ea (shape loaded again, `GetBody()` tested again, then the type test at 0x2a09fa:
  `cmp r3, #0; beq` to the circle case, else 0x2a0b06). That is the threading of the present source; no extra edge shows.
- Segment part: block 74 at 450 to 479 and the front-hit block below 90 are one condition (the front-hit block is 0.1875 of block 74).
  It needs the segment arm at 27.2 to 28.5 percent of the `moving` test (29 now). Without the head factor the model gives 106 slots at
  27.2 percent with the vehicle flag at 51.23 (263 neighbours); 105 slots with only slot 100 wrong at 28.0 or 28.5 alone, or with the
  vehicle flag at 51 alone (274 neighbours). No second estimate on the `moving` test gives 27.2 to 28.5: with the call estimate it
  would have to be 47.8 to 49.4 percent, and a test of a `bool` against zero has none; `moving == true` cannot give it either (if the
  front end left it as a comparison with 1, the equality estimate and the call together would put the segment arm at 51.2).
  A redundant `info &&` in a later condition (removed by VRP behind the first `info->low`) gives 0.85, too much, and inside a
  condition with a call it is swallowed by the flag.
- So work item 2 ends as the last update did, with the reason: **the two needs (flag-true edge above 51.2 percent, segment arm 2 to 6
  percent lower) cannot come from predictors or from a spelling of the tests that leaves retail's branches.** What is left is a block
  that gets its frequency from somewhere else than the estimate (a statement that makes a block at the profile pass and leaves no code).

### Work item 3: the three `trace` calls (calculated)

Blocks 204 and 216 are arm * 0.5 * R * 0.355 (R = pass rate of the range test; 0.355 from the cap tests). They round to 12 when
arm * R is 64.8 to 70.4. The calls give 198 * 0.355 = 70.3. Without any call the flag has 50 percent and the range test 25: 341 * 0.25 =
85 (blocks at 15), and block 74 falls to 341, far below 450. A late range helper gives R = 0.5. With the segment arm at 27.2 to 28.5
percent the calls give 11.7 to 12.3, so the calls stay consistent with work item 2. Retail's arm (0x2a0966 to 0x2a09e8) has the tests in
the order of the present source and no call besides `getBoundingBox` and the comparisons. **No edge structure without a call gives 12.**

### Block order of 98 (model `build/r64/o1.py`, `o2.py`)

Differences now: blocks 11 and 16 exchanged; the group 93, 94, 142 to 150; the group 110 to 119, 161, 170, 105, 225, 250, 251; block 263.
Block numbers are those of `build/r51/ord.py tr98`. One block changed by one or two units: block 294 (the else arm of `ground > closest` behind the loop, 25) at 26 gives 280 of 290 and
puts 11, 16 and the group of 93 right; block 16 at 24 gives 277; block 264 at 1 (3 now) gives 278; both 294 and 264 give 283. These are
equal keys in the heap, so they may stand for a different order of insertion and not for a frequency. `ground > closest` has no estimate
and no second way into its else arm was found.

### Tools checked this visit

Loop forms and exits (border term), a redundant test removed later (`info &&`), `else if` against two statements, nested against joined
tests with a call, a `bool` in front, helpers inlined late (range helper), the predictor table for a second estimate on one edge, a merge
after the profile pass. None applies; the reason for each is above.

### Next steps

1. Do not vary the loop form: the border term is fixed (576).
2. The model is over-determined by natural rules at one point: block 203 at 220 or more with the polygon case below 59.5. Check the
   assumption behind it before any further search: whether r1184 and r1188 share a slot in retail for the same reason (their merge
   needs every more frequent spilled pseudo to be live across them), and whether r1752 can have fewer references in block 30
   (its weight is 40 + b; with three references block 74 would have to be at 550 to 579, with five at 350 to 379).
3. If the assumption holds, the lever is a block of the capsule arm or of the segment arm that exists only at the profile pass.

## Update 2026-12-26 (r63-w3): what stands in the filter and in the TestPoint arm (calculated), a joint window for all slots, no compile

Total attempts: 98. **No attempt was used this visit**: every form asked about was calculated from GCC's rules and the dumps, and none
reaches the windows, so no form was justified. Attempt 98 stays the natural base and 97 the diagnostic. 98 was rebuilt unchanged with
dumps (the object file is identical, md5 37babb61...; no attempt); the rebuild dumps were deleted. The unit and the configuration were
never changed. Scripts of this visit: `build/r63/grid.py`, `fine.py`, `slot100.py` (untracked; run with `PYTHONPATH=build/r59`).

### Work item 1: forms of the filter with a call in exactly one place (calculated, not compiled)

Rules used, each seen in the dumps of 89, 90 and 98 (`040t.profile`):
- An `if` condition that contains any call is wrapped in a clean-up point by the C++ front end (a call has side effects). If the
  condition is `&&` or `||`, the gimplifier stores it in a flag (a PHI of 1 and 0); the flag test has no opcode estimate, so 50 percent.
  A single comparison with a call is not a flag: `forwprop1` puts the comparison back into the test.
- `einline` runs before the profile pass and takes every callee that does not make the caller larger, and every callee whose total
  growth is not positive (one or two callers of a static or comdat function). So an accessor of one load is gone at the profile pass
  whether it is declared in the class or not; the flag stays. A callee is still a call at the profile pass only if it is larger than a
  call and has three or more callers, is above the inline limit, or is `extern template`.
- The call estimate (71 percent against the edge) is put on an edge only if the block behind it holds a call with side effects and is
  dominated by the block of the test.

| Form | What the profile pass sees | Code behind the filter (98 = 1.0000) |
| --- | --- | --- |
| mask test behind an accessor, in the joined condition | whole condition is a flag, 50 percent | 0.877 (as 89) |
| `physics->getIndex()` in the joined condition (the form of West Coast Hustle and of `Character.cpp:7751`) | flag, 50 percent | 0.877 |
| category test behind an accessor, in the joined condition | flag, 50 percent | 0.877 |
| `const b2FilterData& filter = shapes[i]->GetFilterData();` in its own statement, members in the condition | no call, no flag | 1.0000 |
| `b2FilterData filter = shapes[i]->GetFilterData();` (copy) | no call, no flag; three loads in front of the category test unless they are sunk | 1.0000 |
| nested `if`, group test with a late call (`getIndex` not taken by einline) | category edge gets the call estimate, 29 percent | 1.32 |
| nested `if`, mask test with a late call | group test 72 and call 71 together, 86.3 percent | 0.937 |
| `bool` helper for group and mask, inside the joined condition | flag, 50 percent | 0.877 |
| the same helper in a nested `if` | category edge 29 percent, result test 50 | 1.50 |
| `bool` helper for the whole filter, early returns or one return expression, taken by einline or late | flag or call result, 50 percent | 0.877 |

71 percent on the group test alone needs the group test to be a flag **and** the block of the mask test to start with a call that
einline does not take. No form above does both: a single comparison is never a flag, and a call in the mask test is in the same full
expression as the group test or leaves the opcode estimate on it. **So the diagnostic of 94 has no source form in the filter; it only
sets the factor 1.0044.** Combinations were checked as well: accessor filter (0.877) with the nested sensor test (1.15) gives 1.0088
with the head of 90 (`moving` test 2376, window 2360 to 2366) and 0.9922 of 88 with the head `if (info && isCharacter(this)) {...}`
(window 0.9953 to 0.9977). Both miss, and the nested sensor test is refuted by the listing (r52).

### Work item 2: one habit for the four calls (binary and calculation)

- Symbols (`config/symbols.tsv`, local): the game has the run-time flags `gDebugTestRay`, `gDebugCollision`, `gDebugPathFinding`,
  `gDebugCharacter` and others next to `GS3DStuff::draw3DLineBuffered`. Retail's `TestRay` reads `gDebugTestRay` once and calls
  `draw3DLineBuffered` once, at the top. A debug drawing inside the loop would be code in retail; there is none.
- The assert macro of this code base leaves a function static `isIgnoreAssert` (14 symbols: `glf` and two `Mission` functions).
  `TestRay` has none, and an assert puts its call behind its own test, not at the start of an arm.
- A call in front of every `continue` of the loop head (owner test, vehicle test, filter, sensor test), calculated: the pass rates
  become 0.9429, 0.9805, 0.622 and 0.71, together 1.72 times the frequency of 98 behind the head. Refuted.
- A call in front of the range `continue` of the moving arm as well (the same pattern as in the TestPoint arm): the capsule block gets
  1.42 times its frequency (299; it must stay at 210 to 229). Refuted. A call at the start of every arm makes the `moving` test 50/50
  (r60). So the pattern is not applied evenly; the TestPoint arm is the only place that takes it.
- New candidate, calculated and rejected: the TestPoint arm as a `static` function that is called once and is too large for einline
  (it is then inlined by "inline functions called once", after the profile pass). It would explain all three calls by one statement.
  But the caller then tests a `bool` result at 50 percent: the join in front of `if (onSlope)` (profile block 223, 316 now) gets 99
  from the arm in place of 47, so 368; and inside the callee both edges of each range test are early returns (39 percent), pass rate
  0.372 in place of 0.355, so blocks 204 and 216 round to 13 (they must round to 12). Not compiled.
**The four calls stay inferred; nothing in the binary supports a debug or assert statement at these places.**

### Work item 3: the remaining 12 instructions (model)

- Slots 96/100 as an inequality (references from `cd_tr97.txt`, weights are frequency / 10): retail needs
  4 * w(capsule block 203) > 4 * w(block 30 in front of the loop) + w(block 74, the back-hit `TestSegment`) > weight of r135.
  With block 30 at 100 that is: block 203 at 220 to 229 **and** block 74 at 470 to 479. Ties go the wrong way (model, `slot100.py`).
  The exit estimate of the shape loop cannot give block 30 below 100: the guessed iteration count is capped at 100
  (`max-predicted-iterations`), so 1 percent whatever the bound.
- `build/r63/grid.py` and `fine.py` scan the `moving` test (edge 93 to 94 of the profile blocks of 88), the TestPoint flag (97 to 98)
  and the vehicle flag of the moving arm (242 to 243) together, with the head of 90 and the factor of 94. **First point with all 106
  slots: `moving` test 27.6 to 27.8 percent for the segment part, TestPoint flag 71.5 to 72, vehicle flag 51.5 to 52; 277 neighbours**
  (98: 275, 97: 273). Block values there: `moving` test 2365, back-hit block 467 to 473, front-hit block 88 to 89, capsule block 220 to
  223, polygon case 58 to 59, TestPoint arm 184 to 187. The producible point next to it (28, 72, 51.23 = opcode nonequal, opcode
  nonequal, opcode nonequal with call) has 105 slots and 277 neighbours; with the vehicle flag at 50 it has 273.
  The neighbour count jumps by up to ten for one unit, so the window is narrow and may be an accident of rounding.
- No source gives these estimates: the `moving` test compares a `bool` with zero (no opcode estimate), the other two are flags.
  What the three numbers say is the direction: the moving arm 1.4 to 2 percent more, the segment part 3 to 4 percent less, the
  TestPoint arm 6 to 7 percent less, and the capsule arm 3 to 4 percent above the arm of the type switch.
- The cost of `moving` (8 * frequency / 10 - 576) has a second term nobody varied: 576 is the memory move cost times the entry and
  exit edge frequencies of the allocator's loop region (`calculate_allocno_spill_cost` when the parent allocno is spilled). The region
  of the shape loop in the allocator dump (`Loop 2`, header bb33) also holds blocks of the code behind the loop (bb244 to 246, source
  line 1479, exit 245 to 248). One unit less on those edges gives cost 1312 and `GetBody()` in r2 without any factor. Not calculated
  further: the graph at allocator time is needed (the block numbers of `193r.bbro` do not match the region list).

### Tools checked this visit

Helpers inlined late and what decides einline (work item 1), flags against joined tests, the predictor table, a uniform call pattern
(work item 2), a called-once static helper (new), the loop exit estimate (new: capped), the slot inequality for 96/100 (new), the
joint scan of three estimates (new), the border term of the spill cost (new, open).

### Next steps

1. Calculate the border term: list the entry and exit edges of `Loop 2` from the allocator's own graph (dump `-fdump-rtl-ira-blocks`
   or the `192r.dce` graph before bbro) and see which source statement behind the loop sets their frequencies. It is the only lever
   found that gives r2 without a factor in the head.
2. For slots 96/100 look for what raises the capsule block against the type switch by 5 percent with the vehicle flag still at 50, or
   lowers the back-hit block to 470 to 479; the head factor is needed with either.
3. Do not compile: any filter form of the table above, a call pattern in front of the `continue` statements, the TestPoint arm as a
   static function.

## Update 2026-12-26 (r62-w3): the rows nobody had analysed, the insn chain against retail, attempts 95 to 98

Total attempts: 98. Four of the six allowed attempts were used (95 to 98); for the other two no calculated form was left. None matches.
**Best form without a diagnostic statement: attempt 98** ([LevelObjectTestRay-attempt98.patch](LevelObjectTestRay-attempt98.patch), a patch
against the saved fragment): 7908 bytes, which is retail's size, 560 different lines of 3410 (90: 594), 275 of 290 neighbours, 101 of 106 slots.
**Best diagnostic: attempt 97** ([LevelObjectTestRay-attempt97.patch](LevelObjectTestRay-attempt97.patch)): 98 with the diagnostic filter
statements of 94; 7920 bytes, 553 different lines, 273 neighbours, 105 slots. Compared insn by insn in the order of the insn chain it differs
from retail in **12 instructions in two places** (slots 96/100, and r2/r3 at +0xc20); everything else that is different in the listing is the
place of blocks. Use 97 for dumps and 98 as the candidate. The unit and the configuration were never changed; nothing had to be restored.
Dumps kept: `build/r37/tr97` and `build/r37/tr98` (untracked, 41 MB each).

Two source statements were found this visit; both are inferred and both were predicted before the compile:

- **`onSlope` in the polygon case of the moving arm** (95). Inferred from the reload registers only: retail's rotation in the two update
  blocks is the one that results when the sloped update stands in front of the closest update in the insn chain. A matched sibling in
  `PhysicAttributes.cpp` (the pair test with `bool floating = false; if (...) floating = true;`) uses the same flag style.
- **The vertex count in a local in front of the edge search** (97): `const int vertexCount = shape->GetVertexCount();` then
  `for (edge = 0; edge < vertexCount; ++edge)`. Inferred from the operand order of the latch comparison at +0x1c1e. The old spelling gave
  retail's order in 90 by the accident of one SSA name; this one gives it for the reason below and does not depend on the flags in front.

### The rows of the last update that had not been analysed

1. **Three literal pool words at +0x410 that "only retail has":** not a difference. Ours has the same three words
   (`R_ARM_GOT32` of the two `CollisionHelpers` vtables and of `LevelObject::s_type`); `objdump` prints words of zero that carry a
   relocation as `...`. The same holds for the single `ldr r3, [pc]` that the chain comparison still lists in block 18.
2. **Five words at +0x1c4c that "only ours has", 8 bytes too many (94):** the five words are retail's pool of +0x1a5c at another address.
   The 8 bytes were two literals (0x42c80000, 0x424) that ours repeats in the pool in front of the edge search (6 words, retail 4 at
   +0x1638), because the first use is out of reach of the earlier pool in ours' block order. It follows the block order; no statement.
3. **Registers at +0x14a8 to +0x14ee and +0x1620 to +0x1630:** one step of the reload rotation in the closest update (retail r2, r3, r4, r0;
   ours r3, r4, r0, r1) and in the sloped update (retail r3; r4; r5, r0, r1; ours r2; r3; r4, r5, r0). Cause: the order of the two updates in
   the insn chain. Statement: the flag `onSlope` (prediction of 95 below). Settled by 95.
4. **`cmp r6, r1; bge` against `cmp r1, r6; ble` at +0x1c1e:** GCC puts the lower SSA version first. The incremented counter is `edge_741`
   (95). Loop header copying makes a second load of the count and gives it a released name, and that name is the one of the PHI which jump
   threading made in `vrp1` for the test of `getPolygonShape` (912 in 90; `build/r62/hist.py` and `newn.py` show it). The names that `vrp1`
   uses for its PHIs are those of its own removed `ASSERT_EXPR`s, taken in a fixed order; each flag whose test is threaded in front of the
   helper (94's, 95's) takes one, and the helper's PHI gets the next: 278 in 94, 95 and 96, below 741. Statement: the count in a local
   (prediction of 97 below). Settled by 97.

### Method: the chain comparison

`python build/r62/cd.py tr<N>` (after `. build/r37/env.sh`; needs `build/r62/ret.dis`, the retail disassembly of the function, and
`build/r62/o<N>.dis` from `arm-eabi-objdump -dr build/r37/tr<N>/x.o`) pairs every insn of ours with retail's through the exact block
pairing and prints them in the order of the insn chain of `192r.dce`, which is the order reload works in. Lines with `#` differ. It removes
everything that only block order causes, so what is left is registers, slots and operand order. Totals (one line is the pool artefact of
row 1): 90: 72, 94: 42, 95: 49, 96: 14, 97: 13, 98: 48. Other tools written this visit, all in `build/r62` (untracked):
`sd.py <N> retlo rethi ourlo ourhi` (two address ranges side by side), `adj.py`/`relab.py` (block order model with changed frequencies and
with blocks renumbered in the chain), `trk.py` (frequency of a block through the tree dumps), `hist.py <tag> <version>...` (what an SSA
version names in every tree dump), `newn.py <tag> <passA> <passB>` (names made and released between two dumps).

### What is left in 97

1. **Slots 96 and 100** (6 instructions: +0x470, +0x9e4, +0x6ba, +0x6e2, +0x6ec, +0x760). Unchanged from the earlier updates: the address of
   `reversed` (weight 88) against the capsule values of block 203.
2. **r2 and r3 at +0xc20** (6 instructions). Unchanged: the front-hit block must be below 90 and has 91.
3. **Block order**, 273 of 290, and with it the size (7920, 12 bytes of repeated literals). Blocks of equal frequency, as the last update says.

All three are frequencies of single blocks that are off by one or two percent; no row is left whose cause is unknown.

### The factor 1.0044 (calculated, nothing compiled)

The frequencies of 90 from the loop header to the `moving` test are 9900, 8638 (factor 0.8725: `info` 85 percent, `owner == this` 15),
8262 (0.9565: vehicle flag 29, pointer equality 15), 4709 (0.57: category 50, group 72/28, mask 50), and 2355 behind the sensor flag.
`build/r62/trk.py` shows the same numbers in `mergephi2`, `vrp1`, `dom1`, `pre` and `final_cleanup`: **no pass after the profile pass
changes them** in 90, so threading or duplication of these blocks is not the source of the factor. The `moving` test must be 2360 to 2366.
With one estimate changed that needs the group test at 71 (94's diagnostic), or the vehicle flag near 27, or the pointer equality near
13.7, or `owner == this` at 14.5 to 14.8, or `info` near 83; the last update lists which predictors would give them, and none belongs to a
statement that retail's code shows.

### The sibling functions (idea 3)

The matched functions of `PhysicAttributes.cpp` that use the heights compare with the literals directly (`info1->bottom == -999999.0f`,
`!(low1 == -999999.0f) && !(high1 == 999999.0f), low1 == -999999.0f`) and set `bool` flags by `if (...) flag = true;`. That supports the
flag style of the segment arm and of 95 and the form `slopedIsTop = info->low == kNoLow`. The form with both tests joined
(`if (low == kNoLow || high == kNoHigh) { if (low == kNoLow) ... }`) was calculated for the polygon case and rejected: retail keeps the block
of the maximum of four out of line and the one of the minimum of four inline, which needs the two arms at 15 and 7, not at equal frequencies.

### Attempts

| Attempt | Change | Size | Different lines of 3410 | Neighbours of 290 | Slots of 106 | Chain lines |
| --- | --- | --- | --- | --- | --- | --- |
| 90 | base, not compiled again | 7904 | 594 | 274 | 101 | 72 |
| 94 | diagnostic of the last update, not compiled again | 7916 | 593 | 272 | 105 | 42 |
| 95 | 90 with `onSlope` in the polygon case | 7908 | 568 | 274 | 101 | 49 |
| 96 | 95 with the diagnostic filter statements of 94 | 7920 | 561 | 272 | 105 | 14 |
| 97 | 96 with the vertex count in a local in front of the edge search | 7920 | 553 | 273 | 105 | 13 |
| 98 | 97 without the diagnostic statements | 7908 | 560 | 275 | 101 | 48 |

95 was also rebuilt once unchanged with `-fdump-tree-vrp1-details-blocks` (same object file; not an attempt).

### Inferred statements in 98

`RayTrace`/`trace` (three calls in the TestPoint arm), `getPolygonShape`, `onSlope` in the segment arm (74) and in the polygon case (95),
the vertex count in front of the edge search (97). 97 adds the diagnostic flag and the fourth `trace` call in the filter, which are not a
source form.

### Next steps

1. Find the source of the factor (0.42 percent more behind the filter). With it, 12 instructions and the block order are left.
2. The front-hit block below 90 (91 now) and slots 96/100 are the two remaining instruction differences. Both are frequencies; the windows
   are in the updates of r60 and r61. Look for one cause in the head of the segment arm that lowers the front-hit block by a little more than
   one percent without touching the capsule block.
3. When 1 and 2 are done, judge the block order again with `build/r61ord.py`; it cannot be judged before.
4. Not tried: why r9 and fp in the edge search need both the flag and the factor (96). They are right in 97, so it only matters if the
   factor comes from another place.

### Prediction of attempt 95 (written before the compile)

**95: 90 with the flag `onSlope` in the polygon case of the moving arm:** `bool onSlope = false;` behind the `TestSegment` test, `onSlope = true;`
at the end of the `info->low == kNoLow` arm and of the `info->high == kNoHigh` arm, and behind them
`if (onSlope) { if (fraction < sloped) {...} } else { if (!(fraction < closest)) continue; ...; continue; }`, as the segment arm has it.
Reason: a comparison of 90 and 94 with retail insn by insn in the order of the insn chain (`build/r62/cd.py`) leaves, in the polygon case,
only reload registers that are one step of the rotation apart in the blocks of the closest update (retail r2, r3, r4, r0; ours r3, r4, r0, r1) and
of the sloped update (retail r3; r4; r5, r0, r1; ours r2; r3; r4, r5, r0). Retail's registers are what the rotation gives when the closest update
stands behind the sloped update in the chain: the last reload in front of the sloped test is `mov r2, sl` of the maximum of four (r2 in both), the
sloped update then ends with r1 and the closest update starts with r2. In 90 the closest update is the `else` arm and stands in front.
Frequencies (calculated): the three ways into the flag test are threaded, the copies of the test are merged into the sloped test and the closest
test, which get the true frequencies of their ways (5.55 and 7.40, rounded 6 and 7, as now); the two update blocks keep the estimate of the flag
test, 3.2 each (now 3 and 4). All these blocks weigh 1 in the allocator, so no slot cost changes. Block order model (`build/r62/relab.py tr94`
with the closest blocks renumbered behind the sloped blocks and the update blocks at 3): 272 neighbours as now; the retail order needs the sloped
test at 6 or less and the closest test at 7 or more.
Prediction: the 23 lines of the chain comparison in the blocks of the two updates (ours +0x14a4 to +0x14e2 and +0x17be to +0x17d2) become
retail's; 101 slots and 274 neighbours as in 90; size 7904; `GetBody()` stays in r1 (nothing in front of the `moving` test changes).
Open, not predictable with the tools: the flag adds one PHI name, which may turn the operand order of a comparison (94 turned `cmp r6, r1` at
+0x1c1e with its flag).
Result: 7908 bytes (retail's size for the first time), 568 different lines (90: 594), 274 neighbours, 101 of 106 slots. The 23 lines are
retail's, slots and neighbours are as predicted, `GetBody()` is still in r1. The size was predicted wrongly (7904). The open point happened:
`cmp r1, r6; ble` at +0x1c1e, as in 94.

### Prediction of attempt 96 (written before the compile)

**96: 95 with the diagnostic change of 94** (the group test through a flag and a fourth `trace` call, 71 percent in place of 72; not a source
form, it only sets the factor 1.0044). One change against 95. Reason: 95 and 94 differ from retail in separate places of the chain comparison,
and the sum has not been seen. Calculated from the two comparisons (`build/r62/cd_tr94.txt`, `cd_tr95.txt`): the 23 lines of the update blocks
stay retail's (95), the slots 100/104 and 136 to 144 and `GetBody()` in r2 with the start of the polygon case become retail's (94).
Prediction: 18 lines of the chain comparison stay different: the unrelocated pool load (not a difference), slots 96/100 of the capsule block
(6 lines, +0x470, +0x9e4, +0x6ba to +0x760), the block at +0xc20 (6 lines), r9/fp in the edge search (4 lines) and `cmp r6, r1` at +0x1c1e
(1 line). 104 or 105 of 107 slots. Size 7908 or 7916: not predictable, it depends on the reach of the pool behind +0x1638.
Result: 7920 bytes, 561 different lines, 272 neighbours, 105 of 106 slots, **14 lines in the chain comparison**. The two changes add up as
predicted, and one place is better than predicted: r9 and fp in the edge search are retail's (they were exchanged in 90, 94 and 95, so they
need the flag of 95 and the factor together; the cause was not looked for). The size was left open in the prediction; it is 12 bytes over.

### Prediction of attempt 97 (written before the compile)

**97: 96 with the vertex count read in front of the edge search:** `const int vertexCount = shape->GetVertexCount();` stands in front of
`for (edge = 0; edge < vertexCount; ++edge)` in place of behind the loop, and the loop tests the local. One change against 96.
Reason: the operand order at +0x1c1e. GCC puts the lower SSA version first. The incremented counter is `edge_741`. In 90 the count of the
copied loop test had the version 912, in 94, 95 and 96 it has 278: loop header copying takes a released name for the second load of the count,
and that is the name of the PHI that jump threading made for the test of `getPolygonShape` in `vrp1`. Each flag in front of it (94's, 95's)
takes one name more from the same list, so the count gets the next one, which is lower than 741. With the count in a local that is set once in
front of the loop no second load exists; the test compares `edge_741` with the version of the local, which is made when the function is put
into SSA form and is above 1400 (the names of this part are 1455 to 1478 in 95). Retail loads the count once in front of the loop into
`[sp, #36]` and reads that slot at the latch and behind the loop, which both spellings give.
Prediction: `cmp r6, r1; bge` at +0x1c1e, so 13 lines of the chain comparison in place of 14; slots, neighbours and the other 13 lines as in 96.
Open: loop header copying then takes one name fewer, which may shift the names of other loop head PHIs made after it (the order of the copies
at +0x480 and +0x1eb0 depends on those).
Result: 7920 bytes, 553 different lines, 273 neighbours, 105 of 106 slots, **13 lines in the chain comparison**. As predicted:
`cmp r6, r1; bge` at +0x1c1e, nothing else changed in the chain. The open point did not happen: the copies at +0x480 and +0x1eb0 are unchanged.
One block more (255) stands in retail's place.

### Prediction of attempt 98 (written before the compile)

**98: 97 without the diagnostic change of 94**, which is 95 with the vertex count in front of the edge search. It is compiled so that the best
form without any diagnostic statement is one that was measured. Prediction: the chain comparison of 95 less the line at +0x1c1e, 48 lines
(r9 and fp in the edge search stay exchanged, they came right in 96 with the factor only); size 7908; 101 slots; 274 or 275 neighbours;
about 560 different lines.
Result: 7908 bytes, 560 different lines, 275 neighbours, 101 of 106 slots, 48 lines in the chain comparison. As predicted in every number.

## Update 2026-12-26 (r61-w3): references of the segment arm, the range helper, attempt 94 (diagnostic)

Total attempts: 94. One of the six allowed attempts was used, as a diagnostic; for the other five no natural form is known.
None matches. **Best natural form: still attempt 90** ([LevelObjectTestRay-attempt90.patch](LevelObjectTestRay-attempt90.patch)).
**Attempt 94** ([LevelObjectTestRay-attempt94.patch](LevelObjectTestRay-attempt94.patch), a patch against the saved fragment; 7916
bytes, 593 different lines, 105 of 106 slots, 272 of 289 neighbours) is the first form with the slots and `GetBody()` in r2 together.
It is a diagnostic: its flag and its `trace` call in the filter are inferred from the frequency window only and are not natural source.
Use it as the base for dumps, not as a candidate. The unit was never changed; nothing had to be restored. The dumps of 90 were
already in `build/r37/tr90` (same object file), so 90 was not rebuilt.

### Work item 1: every reference of `low`, `high`, `entry` and `exit` in the segment arm

Retail and 90 are the same instruction for instruction from +0x63a to +0xdf6, except the exchanged r2 and r3 at +0xc20 to
+0xc2e; the blocks of the arm that stand further back differ in their place only. Both keep `low` in slot 92, `high` in slot 60 and `entry` in slot 40, so every reference is a
store or a load of its own. **No reference exists in one and not in the other.** (`build/r61refs.py tr90 396 395 942 972` lists the
insns of 90 from `164r.dce`; `PYTHONPATH=build/r59 TAG=tr90 python build/r59/rf.py 396 942` the blocks and weights.)

| Value | References in 90 (final block, frequency, weight = frequency / 10, at least 1) | Retail |
| --- | --- | --- |
| `low` (r396, slot 92), cost 8 * 35 = 280 | set in 86 (box arm, 127, 12) and 87 (`info` arm, 55, 5); `low == kNoLow` in 94 (23, 2; the copy at 0x2a0fec is made by bbro after the allocator), 103 (11, 1), 109 (23, 2), 137 (11, 1), 142 (23, 2); `low > entry` in 98 (45, 4); `low > exit` in 100 (11, 1) and 147 (4, 1); `position.Z + step.Z < low` in 102 (11, 1); `low > position.Z` in 149 (2, 1); `low - position.Z` in 108 (4, 1) and 150 (1, 1) | the same 14: stores at 0x2a0808 and 0x2a0bd4, loads of `[sp, #92]` at 0x2a087c, 0x2a090e, 0x2a0d80, 0x2a0dae, 0x2a0dbc, 0x2a0dde, 0x2a0e76, 0x2a0f80, 0x2a0faa, 0x2a0fba, 0x2a0fcc, 0x2a1160 and the copy 0x2a0fec (17 lines with `[sp, #92]` in both listings, two of them of another value in front of the loop) |
| `high` (r395, slot 60) | set in 86 and 87; 14 uses (`high < entry`, `high < exit` twice, `position.Z + step.Z > high`, `high == kNoHigh` five times, `high < position.Z` twice, `high - position.Z` three times) | the same (25 lines with `[sp, #60]` in both listings) |
| `entry` (r942, slot 40), cost 8 * (9 + 9 + 4) = 176 | set and loaded in the front-hit block 89 (91), loaded in 98 (45) | the same: `str r0, [sp, #40]; ldr r1, [sp, #40]` at 0x2a083e, `ldr r1, [sp, #40]` at 0x2a0d82 |
| `exit` | three temporaries of one use each (front hit above, front hit below, back hit with two uses in a register) | the same |

So none of the spellings asked about is in retail: `info->low` or the box member read again would load `[r4, #4]` or `[r0, #8]` where
retail loads `[sp, #92]`; `low > entry` is loaded and compared once; the capping condition loads both locals at each of its five
places; `entry` is stored and loaded in the front-hit block. The allocator dump of 90 has no register move between two allocnos of the
loop region either (13 copies, all of kind `shuffle`), so no pair of names can be merged without changing code, and "one allocno
fewer" has no source. **The three costs are frequencies only:** `entry` at 160 needs the front-hit block below 90 (91 now); `low` at
272 needs one of block 87 below 50, 94, 109 or 142 below 20, 98 below 40 or 86 below 120; the temporary of `slopedIsTop` is unchanged
from the last update. `build/r60/whatif.py tr90 "cost=r942:160"` and `"cost=r396:272"` both put r1281 in front of `moving`.

### Work item 3: a late range helper in the TestPoint arm (calculated, not compiled)

A `bool` helper that is inlined late and returns early for a shape outside the range gives the caller one flag test of 50 percent in
place of the two tests of 29 and 50 percent that the second and third `trace` give (pass rate 50 in place of 35.5 percent). Model
(`PYTHONPATH=build/r59 python build/r59/cand.py "197>199=5000,198>199=0,209>211=5000,210>211=0"`): 105 slots as before, but **262
neighbours in place of 272**; blocks 204 and 216 get 17.6 and no longer round to 12. A helper that also fetches `low` and `high`
(`bool range(position, step, low&, high&)`, the code of the moving arm) would put its call into the first block of the arm and so
replace the first `trace` (29/71 on the TestPoint flag), but the same helper in the moving arm is refuted (last update), and its pass
rate is the same 50 percent. The two directions also differ in the operand order of one comparison (`high < position.Z` against
`position.Z + step.Z > high`), so one helper cannot produce both. **A range helper replaces the first call at most, never all
three.** The pass rate that keeps the order is 32.7 to 35.5 percent; among the estimates of GCC 4.4 only "call in the continue block,
then an unpredicted test" (0.71 * 0.5) gives it.

### Windows against the predictors of GCC 4.4.0

All single estimates and all combinations of two and three (Dempster-Shafer, as `predict.c` combines them) of pointer 85, opcode
nonequal 72, opcode positive 73, call 71, early return 61, goto 70, const return 67, negative or null return 96 and fp opcode 90
were calculated against the four windows of the last update. The `continue` predictor is 50 percent in this compiler (dump of 88).
- `moving` test (28.6 to 28.8 for the segment arm): nothing of one or two predictors; only pointer + early return + fp opcode (28.7).
- group test of the filter (70.95 to 71.43): **71, the call estimate alone**; also early return twice (70.98).
- vehicle flag (26.2 to 27.4): 27, opcode positive alone.
- pointer equality (13.5 to 14.2): opcode nonequal + call (13.71).
None of these belongs to a natural spelling: the group test is an `int` comparison (72 on trees) and the block behind it holds no call.

### Result of attempt 94

7916 bytes, 593 different lines, 272 neighbours, 105 of 106 slots (only 96/100 exchanged). **Every prediction held:** the `moving`
test has 2365 and `moving` costs 1312 (priority 7); `GetBody()` is in r2 at +0x632 and +0xdf8 and the lines from +0xf1a to +0xf34 are
retail's; slots 104 and 120 to 144 are right; +0xc20 is still exchanged. So one factor of 1.0044 behind the filter of 90 gives the
slots and r2 together, as the model said. What is left in 94:

1. Block order, 272 of 289 (most of the 593 lines). **Every difference is the order of blocks of equal frequency**
   (`python build/r61ord.py tr94` prints both orders with the frequencies): retail has 11, 16 where ours has 16, 11 (25 each); 109,
   142..150, 93 where ours has 93, 142..150, 109 (23 each); 233..284 in front of 110..253 where ours has the reverse (7 each); 296, 297
   directly behind 294 (they were there in 90); and the tail 283, 265, 242, 276, 257 against 265, 257, 283, 242, 276 (1, 1, 1, 0, 1).
   On the real graph of 94 (`python build/r61scan.py tr94`) one unit on four blocks gives 280: 297 at 13 (or 294 at 11, 293 at 24),
   16 at 24, 266 at 1, 257 at 0. One extra block without code hung behind any block (`build/r61dummy.py`) gives 274 at most, so it
   is not one missing or additional block. The order of 296/297 changed between 90 and 94 although their own frequencies did not, so
   these places follow the frequencies of the loop and cannot be judged before those are retail's.
2. +0xc20 (r2 and r3 exchanged): the front-hit block must be below 90; it has 91 (93 showed that this is enough).
3. Slots 96 and 100: unchanged (the address of `reversed`, weight 88, against the two capsule values).
4. Registers at +0x14a8 to +0x14ee and +0x1620 to +0x1630 (the sloped update of the polygon case), `cmp r6, r1; bge` against
   `cmp r1, r6; ble` at +0x1c1e, three literal pool words at +0x410 that only retail has and five at +0x1c4c that only ours has, 8 bytes too many. Not analysed this visit.

### Next steps

1. The source of the factor is still missing. 94 shows what it must do: 0.42 percent more behind the filter (or the `moving` test at
   28.6 to 28.8 percent), and the front-hit block 1.5 percent lower than that gives. Head, filter, sensor test and their predictors
   are exhausted (tables of the last two updates and the predictor table above).
2. Work on point 4 with the dumps of 94 (`build/r37/tr94`): these places no longer hang on `GetBody()`.
3. Do not compile again: 94; a range helper in the TestPoint arm; any spelling of `low`, `high`, `entry` or `exit` that changes the
   number of loads.

Tools checked this visit: helpers inlined late (calculated, work item 3), names and copies (allocator dump), flags against joined
tests and the predictor values (table above), references against the listing (work item 1), the block order simulator on the real
graph of 94.

### Prediction and result of attempt 94

**94 (diagnostic, not a candidate): 90 with the group test of the filter through a flag whose other arm starts with a call:**
`if (categoryBits == 0) { bool otherGroup; if (groupIndex != physics->index + 1) otherGroup = true; else otherGroup = false;
if (otherGroup) continue; trace(RayTrace<int>::event); if (maskBits == 0) continue; }`. Written before the compile. The flag is a PHI
of two constants, as the flag of the sensor test is, so it reaches the profile pass; its test has no opcode estimate and the block behind
its other edge starts with a call, so the `continue` gets 71 percent in place of 72 (model `build/r60/s90.py "55>57=7100"`). Everything
behind the filter then has 1.0044 of the frequency of 90: the `moving` test 2365 (cost of `moving` 1312, priority 7 with divisor 187),
the polygon case 59.47, rounded 59 (r1281 costs 120, priority 7, the cheaper one), the capsule block 210. Prediction: r1281 is pushed in
front of `moving`; **`GetBody()` takes r2 at +0x632 and +0xdf8** and the reloads from +0xf1a to +0xf34 become retail's; **105 of 106
slots** (only 100 wrong); 272 neighbours; `frontNormal.x` and `.y` at +0xc20 stay exchanged (front-hit block 91); size 7908 to 7916;
fewer than 594 different lines. The compile decides the central claim of the last three visits, which no form has shown yet: that one
factor of 1.0025 to 1.0049 behind the head of 90 gives the slots and r2 together.

## Update 2026-12-26 (r60-w3): replay of the allocator's push order, attempt 93 (diagnostic), parked

Total attempts: 93. One of the six allowed attempts was used, as a diagnostic; for the other five no natural form is known.
None matches. **Best form: still attempt 90** ([LevelObjectTestRay-attempt90.patch](LevelObjectTestRay-attempt90.patch), 7904 bytes,
594 different lines, 274 of 289 neighbours, 101 of 106 slots). The unit was never changed; nothing had to be restored.
Inferred statements in the best form are unchanged from r59-w2 (the three `trace` calls of the TestPoint arm, the `onSlope` flag and
the others listed there).

### Prediction and result of attempt 93

**93 (diagnostic, not a candidate): 90 with a `trace(RayTrace<int>::event)` call as the first statement of the front-hit arm
(`if (frontHit) {`) of the segment part.** Written before the compile. The replay of the push order (`build/r60/irasim.py`, exact for all
208 potential spills of the shape loop of 90) says that in 90 one more allocno pushed in front of the first choice at priority 7 is enough
for the argument `&body->xf` (r1281) to be pushed in front of `moving`. The nearest one is r942, the value `entry` of the front-hit arm
(two references in the front-hit block, one in the block of `low > entry`): cost 176 now, 160 or less needed, which is the front-hit
block below 90 (90.9 in 90). The note also says that +0xc20 needs that same block outside 90 to 99. The call gives the `frontHit` test
29 percent, so the front-hit block gets 53 and r942 costs 96; the polygon case stays at 59 and `moving` at 1304, unlike in 92.
Prediction: r1281 is pushed in front of `moving` and `GetBody()` behind it; **`GetBody()` takes r2 at +0x632 and +0xdf8** and the
reloads from +0xf1a to +0xf34 become retail's; **`frontNormal.x` and `frontNormal.y` at +0xc20 take r3 and r2** (costs 40 and 40,
priority 2 for both); about 93 slots and about 240 neighbours (model), more than 594 different lines, size about 7904.
The compile decides whether r2 follows from the push order alone when the polygon case keeps the costs of 90, and whether +0xc20
hangs on the front-hit block.

**Result of 93:** 7896 bytes, 2142 different lines, 233 neighbours, 88 of 106 slots (model: 93 and 240). Both register predictions
hold. r1281 is pushed at 248 and `moving` at 249 (priority 7, 162 left); `GetBody()` is `ldr r2, [r3, #12]` at the head of the moving
part (ours +0x62c) and `adds r1, r2, #4` in the polygon case, as in retail (+0xdf8, 0x2a0b0e). The front-hit copy reads
`ldr r3, [r2, #0]; ldr r2, [r2, #4]`, as retail does at 0x2a081a (90 has r2 and r3 exchanged). The reloads from +0xf1a to +0xf34 were
not compared line by line. So the model is decided on two points: **with the head of 90 and the costs of 90 in the polygon case, one
cheaper allocno in front of `moving` is enough for r2, and the registers of +0xc20 hang on the frequency of the front-hit block
(final block 89) alone.** The form itself is no candidate: retail has no call there, and the 29 percent wreck the slots and the block
order of the segment part.

### What the listing says about `slopedIsTop` (work item 1; no compile)

Retail builds the flag at both places through a byte temporary and stores it at sp+64: `movs r5, #0; (fcmpeq); beq; movs r5, #1;
lsls/lsrs #24; str [sp, #64]` at 0x2a0f50 and the same with r4 at 0x2a10b8. This is the code of 90. Therefore: a form without the
flag (comparing the stored shape's info later) is refuted by the store; the test in front of the `sloped` assignment is refuted by
the instruction order; `low` in place of `info->low` is not in scope at the first place (retail loads `[r4, #4]`) and at the second
retail uses the register that already holds `info->low`. `if/else` and `?:` become the same statement as the direct form in phiopt and
folding (by reasoning from the passes, not compiled), so they cannot change pushes, divisor or slots. The temporary of the first place
(r1153) costs 8 * (7 + 4 + 8) = 152 in 90; 112 or less would also put r1281 in front of `moving`, but that needs its block below 60,
and slots 176 to 192 need the same block at 70 to 109.

### Replay of the push order (`build/r60/irasim.py`)

`load(tag)` reads conflicts, hard register conflicts, costs and pushes of region l2 from `build/r37/<tag>/x.cpp.178r.ira`;
`sim(...)` replays the potential spills. With 13 available registers, hard register weight 1 and without r1786, r1787 and r1789
(never pushed), **all 208 potential spills of 90 come out in the dump's order.** Rules that had to be right: priority is
cost / (left conflicts + 1) truncated toward zero (not floored), ties go to the lower cost and then the lower allocno number, and a
cap such as `a1750(r1181,l2: a984(r1181,l3))` is an ordinary l2 allocno. `build/r60/whatif.py tr90 "cost=r942:96"` or `"del=r1153"`
replays with one cost changed or one allocno removed (it stops with an error on a tag whose `moving` is not r490, e.g. 93).

In 90 `moving` is pushed at 225 with priority 6 (1304 / 187) and r1281 at 267 with priority 7 and cost 120. r1281 moves in front of
`moving` if any one of these holds: one allocno fewer among those not yet pushed; r1153 at 112 or less; `moving` at 1309 or more;
r396 (`low` of the segment arm, 14 references) at 272 or less (now 280); r942 (`entry`) at 160 or less (now 176); r864 or r860
(`position.Z`, `position.Y`) at 104 or less (now 120); r1281 at 112 or less. If `moving` falls to 1288 or 1296, r942 at 160 no
longer suffices.

### Frequency windows with the head of 90 (model `build/r60/s90.py`, `build/r60/t2.py`; emulation of 90 on the blocks of 88)

The emulation gives 99 slots and 274 neighbours for 90 (real: 101 and 274) and the block-order differences of `build/r51/ord.py tr90`.

- **`moving` test** (edge 93 to 94, now 29 percent for the moving arm): at 28.6 to 28.8 percent the model gives **105 slots with only
  slot 100 wrong and 274 neighbours**; the front-hit block falls to 90, the polygon case stays at 59. At 28.5 and below the
  neighbours fall to 266. The finer joint window (front-hit block below 90, capsule at 209.5 or more, polygon case below 59.5) is 71.29 to 71.34 percent for the other arm.
- Edge 97 to 98 (pointer and call, now 69.83): 68.0 to 70.0 gives 102 slots, but 266 to 271 neighbours.
- Front-hit block below 90 through the box arm (edge 105 to 116 at 49.0 to 49.5) keeps 99 and 274; through the `frontHit` test
  (edge 119 to 120 at 49.0 to 49.5) gives 275.
- Head: groupIndex test at 70.95 to 71.43 (now 72), `getVehicle` flag test at 26.2 to 27.4 (now 29), pointer equality at 13.5 to 14.2
  (now 15).

No predictor of GCC 4.4.0 gives 28.7 or 71.3 for a flag test, and no combination tried gives it; all natural heads, filters and
sensor forms were compiled by the predecessors.

### The three `trace` calls of the TestPoint arm (work item 2; no compile)

The four windows found for the calls (30 to 33, 51 to 52, 30 to 35, 51 to 54) are one rounding: blocks 204 and 216 (12.57 in 88) must
round to 12, and the head of 90 already gives 12.48, which is its two additional neighbours. A helper inlined late that stood
at the start of the moving arm or of the box arm of the segment part would put a call there: both arms of the `moving` test then hold
calls (50/50; model 59 slots, 228 neighbours), the box arm gets 29 percent (89 slots, 240 neighbours). A late boolean range helper in
the moving arm doubles its pass rate (25 to 50 percent). So a late helper is possible only in the TestPoint arm, and there the first
`trace` is exactly "the arm starts with a call" (29/71). The other two uses of the pattern (segment part, moving part) must be either
written out or inlined early. The siblings in PhysicAttributes.cpp were not read this visit.

### Block order (work item 3)

Of the entries `ord.py` prints for 90, "insert 240" and "insert 71" are artefacts: retail also copies the `moving` test behind block
70 (0x2a058c). The real differences are four:

1. Blocks 11 and 16 (the last `else` of the X and of the Y bounds chain, both at 25) are exchanged.
2. The group 93, 142, 143, 145, 147, 149, 150 stands behind 25, 16, 11 in ours and behind 179 in retail (there as 142 to 150, then 93).
3. The group 110, 112 to 119, 161, 170, 105, 225, 252, 253 stands behind 201 in ours, behind 284 and in front of 320 in retail.
4. The tail is 283, 265, 242, 276, 257 in retail and 265, 257, 283, 242, 276 in ours.

A scan over single blocks (`build/r60/scan90.py`): block 296 (the else arm of `ground > closest`, 25.0) at 26 gives 279 of 289
neighbours; with block 266 at 1 (now 3) 281; with block 257 at 0 (now 1) 283. Alone, block 16 at 24 gives 276 and block 257 at 0
gives 275. All of these are equal keys in the heap of bbro, so the order hangs on one unit of frequency. Exchanging the two arms of
`ground > closest` (`build/r60/swap.py`) gives 272, worse.

### Next steps

1. The single open quantity is the probability of the `moving` test (28.6 to 28.8 percent wanted, 29 now) or an equal scaling of the
   frequencies behind it. With it the model gives 105 slots; 93 shows that r2 and +0xc20 follow from the front-hit block below 90.
   Look for what scales the whole moving and segment part by 0.990 to 0.993 against the TestPoint arm: a second predictor on the
   same test, or a different successor structure of the test's blocks, not a new heuristic of a single arm.
2. Read the siblings in PhysicAttributes.cpp for the heights pattern.
3. Do not compile again: 93 (call in the front-hit arm), any spelling of `slopedIsTop`, exchanged arms of `ground > closest`.

## Update 2026-12-26 (r59-w2): the head of the shape loop, corrected condition for r2, attempts 90 to 92, parked

Total attempts: 92. Three of the six allowed attempts were used; for the other three no form is justified. None matches.
**Base for the slots: still attempt 88** ([LevelObjectTestRay-attempt88.patch](LevelObjectTestRay-attempt88.patch)). **Fewest different lines:
attempt 90** ([LevelObjectTestRay-attempt90.patch](LevelObjectTestRay-attempt90.patch), a patch against the saved fragment): the joined vehicle test
at the loop head, which is also the more natural source. 88 was rebuilt unchanged with dumps (7916 bytes, 605 lines, the same object file; no attempt).

| Attempt | Size | Different lines of 3410 | Slots right of 106 | Neighbours of 289 | Prediction |
| --- | --- | --- | --- | --- | --- |
| 88 | 7916 | 605 | 105 | 272 | |
| 90 | 7904 | 594 | 101 | 274 | neighbours and frequencies right, slots nearly (99 predicted), r2 wrong |
| 91 | 7916 | 605 | 105 | 272 | the second case named in the prediction: the object of 88 |
| 92 | 7888 | 800 | 101 | 258 | push order and neighbours right, register wrong (r3, not r2) |

### How to start the models (they were not documented)

All scripts are untracked files in `build/` of this worktree (`workers/r21-d2`); run them from the worktree root. The dumps of a form are in
`build/r37/tr<N>/`, its source in `build/r37/tr<N>.cpp`.

- Compile a form with all dumps and compare it: `bash build/r53go.sh <N>` (needs `build/r37/tr<N>.cpp`; writes `build/r37/tr<N>.cmp` with the line
  count, `build/r51/o<N>.txt`, `build/r53o<N>.txt`). The last lines of the output give the neighbours (`adj`) and the slots (`right`); `<<<` marks a wrong slot.
- Slots and block order of a compiled form alone: `python build/r51/sl.py tr<N>` and `python build/r51/ord.py tr<N>` (`bash build/r52go.sh <N>` runs both).
- The frequency model is `build/r59/r59n.py` (a copy of `r57n.py`, `r57a.py`, `r57j.py`, `r57g.py`, which had `tr83` written into them). The form is chosen
  with `TAG=tr<N>` (default `tr88`); for 84 and later the final block numbers from 211 on are one higher than in 83, which `OFF` corrects (set
  automatically). `ev2({(a, d): p})` sets the branch from block `a` to block `d` of `040t.profile` to `p`/10000, repeats GCC's frequency
  calculation exactly (`r59g.py`), maps the result on the final graph and returns slots, neighbours and the wrong slots.
  **Validate first:** `python build/r59/r59n.py` must print the numbers of the compiled form (88: `(105, 272, ...)`). It does for 83 and 88; for
  90 it does not (the block mapping fails), so changes are modelled on 88.
- `PYTHONPATH=build/r59 python build/r59/head.py` and `fg.py <blocks>`: profile blocks of the loop head, and final blocks, with frequency and successors.
  `real.py <blocks>`: unrounded frequencies. `rf.py <pseudo or name>` and `slots.py <lo> <hi> ["a>d=p"]`: weights and reference blocks of spilled pseudos.
- `PYTHONPATH=build/r59 python build/r59/scan.py [factors]`: one factor on every block behind one test of the loop head (unrounded profile frequencies).
- `PYTHONPATH=build/r59 python build/r59/cand.py "49>50=8281" "a>d=p,a>d=p"`: one or more changed estimates, with the condition for r2.
- `single.py` and `pairs.py`: every single estimate, and pairs on the way from the head to the polygon case (results in `single.pkl`, `pairs.pkl`).
- Allocator: `bash build/r57ira.sh <N>` cuts the function out of `178r.ira`; `python build/r59/push.py tr<N> ...` prints where `moving` stands in the
  push order of the loop region; `python build/r59/type.py tr<N> <source line>` prints push place and register of the pseudos of one source line.

### Model: a factor behind each test of the head (step 1 of the task)

The factor was put on every block behind, in turn: the `info` tests (final block 34 on), the character test (40 on), the category filter (43 on),
the sensor test (310 on) and the four-way max and min of the heights (71 on). **The five tables are identical.** No spilled pseudo and no block
order decision between the tests reacts to 1 to 4 percent, so only the frequency from the `moving` test on counts. Factors on the two height
arms alone (46 to 57, 58 to 70) change nothing up to 1.08.

| Factor | Slots | Neighbours | `moving` test | Polygon case | r2 |
| --- | --- | --- | --- | --- | --- |
| 0.994 | 99 | 274 | 2357 | 59 | no |
| 0.9953 to 0.9977 | 105 | 272 | 2361 to 2366 | 59 | **yes** |
| 0.9978 to 1.005 | 105 | 272 | 2367 to 2384 | 60 | no |
| 1.01 to 1.02 | 103 | 268 to 266 | 2395 to 2419 | 60, 61 | no |
| 1.0245 | 103 | 266 | 2430 | 61 | no (see below) |
| 1.03 | 103 | 266 | 2443 | 61 | yes |
| 1.04 | 102 | 264 | 2467 | 62 | yes |

**The lead of the last update (1.0245) is refuted**: from 1.011 on, block 76 (`useMesh`) reaches 370, `useMesh` ties with r1747 and slots 140 and
144 go wrong, and six neighbours are lost. What the model wants is the other direction: **0.9951 to 0.9977**, a quarter to half of a percent *less*.

### The condition for r2, corrected

The last two updates named two levers: `moving` at cost 1368 (test at 2430) or "the polygon block at 29". Both were read off wrongly. From the dumps
of 69, 71, 72, 74, 88, 90 and 92:

- r1281 (`&body->xf`, the argument) is set and used in the polygon *case* block (the block with the `TestSegment` call; 59.63, rounded 60), not in a
  block of 30. Its spill cost is 24 for every 10 units of that block: 144 at 60, **120 at 59** (dump of 90). Its priority is the cost divided by
  16 or 17: 9 or 8 at 144, **7 at 120**.
- `moving` (r490) costs 8 times the tens of its test block less 576: 1320 at 2372, 1304 at 2355 (dump of 90). Its priority is the cost divided by
  the number of allocnos of the loop region not yet pushed plus 7. At the first choice between candidates of priority 7 that number is 180 in 74 to 92
  and 179 in 69 to 72, so the divisor is 187 (186): **priority 7 needs cost 1309, that is the `moving` test at 2360 or more**.
- Equal priority: the cheaper one is pushed first. `GetBody()` (r315) is released by the push of `moving`.
- So r1281 is pushed in front of `moving`, and `GetBody()` behind it, when **the polygon case is below 59.5 and the `moving` test is at 2360 or
  more** (factor 0.9951 to 0.9977 on both), or when `moving` reaches priority 8 while r1281 has 8 (test at about 2440 or more; 103 slots).
- This is why 69 and 70 had r2 and 71 lost it: 71 changed the vehicle test from joined to nested, which raised everything behind by 0.7 percent.
  69 had the polygon case at 59 and `moving` at 1304, with a divisor of 186. In 74 the divisor became 187: one candidate fewer is pushed before
  that choice. 72 has a candidate of cost 24 there that 88 lacks, and 88 has r1153 (cost 160, priority 10) behind it that 72 lacks; r1153 is the
  temporary of `slopedIsTop = info->low == kNoLow` in the update behind the flag `onSlope`. **Inferred** that the two are the same pseudo.
- Push places of the argument, the shape type and `GetBody()`: 69 has 229, 249, 253 and r2; 92 has 222, 249, 255 and r3; 88 has 271, 247, 251
  and r1. So the argument has to be pushed first, and then the costs of the case block (59 in 69, 49 in 92) decide between r2 and r3.

Slots need the capsule block 203 at 209.5 or more (210.49 now): r135, `circleRadius`, r1189, r1747 and `useMesh` all hang on it. That is the lower
end 0.9953 of the window. **Both windows are the same quarter of a percent.**

### The natural spellings of the head (step 2)

Frequency behind the head, as a factor of 88, calculated with the rules of GCC 4.4 as the dumps of 53, 56, 88, 89 and 90 show them. 9900 enter the
body. A pointer test has 85 percent; with a call at the start of the guarded block 69.83; pointer equality 15, and 30.17 if the block behind the
other edge starts with a call; a flag test has 50, and 29 if its arm starts with a call (dump of 56 and 90; not always 50 as the last update said).

| Head | Vehicle `continue` | Factor | In the window |
| --- | --- | --- | --- |
| 88: `if (info && owner == this) continue; if (info) { if (isCharacter) { if (owner) { if (owner == getVehicle()) continue; } } }` | 315.9 | 1.0000 | no |
| 90 (and 56): `if (info && isCharacter(this) && info->owner) { if (owner == getVehicle()) continue; }` | 375.7 | 0.9928 | no (compiled) |
| `if (info) { if (isCharacter(this) && info->owner) { if (...) continue; } }` | 262.4 | 1.0064 | no |
| `if (info && isCharacter(this)) { if (info->owner) { if (...) continue; } }` | 452.4 | 0.9836 | no |
| all four parts joined, or the last two joined (`owner && owner == getVehicle()`): flag test 50 percent | 1500 to 4300 | 0.52 to 0.86 | no |
| West Coast Hustle's one block `if (info) { if (owner == this) continue; ...nested... }`: the `this` test gets 30.17 (attempts up to 53) | | 0.8476 | no |
| the same with the joined vehicle test | | 0.53 | no |
| a `bool` set in the block and tested behind it (`ignore`, `locked`) | | about 0.5 to 0.6 | no |
| `isCharacter(this)` as a `bool` in front of the loop, nested tests | 384.5 | 0.9918 | no; and retail calls it inside the loop (+0x4d4) |
| filter through `const b2FilterData& filter = ...;` in its own statement | | 1.0000 | no (not compiled: two names, no frequency) |
| filter with any accessor inside the condition (89) | | 0.877 | no |
| sensor test nested, `if (IsSensor()) { if (info->owner) continue; }` (67) | | 1.15 | no |
| sensor test in front of the filter | | | contradicts the listing (+0x4f4 filter, +0x526 sensor) |

The window needs a vehicle `continue` of 334.4 to 357.1. Single estimates that would give it: the character test at 53 to 56 percent, the pointer
equality at 16 to 17, or one of the two pointer tests at 74 to 79. GCC 4.4 has no rule with these values. Of 27600 pairs of producible estimates on
the way from the head to the polygon case, 12 give r2 with 105 slots and 272 neighbours (`pairs.pkl`); none belongs to a spelling
(for example the second `info` test at 85 with the `groupIndex` test at 71 in place of 72).
**No natural spelling of the head gives the window, and none gives 1.0245 either.** Retail's order of the head tests in the listing is
`info`, owner against `this`, `isCharacter`, owner null, `getVehicle`, compare, filter (three fields), sensor flag, owner; every head above keeps it.

### What the three compiles showed

- 90: the joined vehicle test is the better head for the block order (274; 14 lines from +0x1006 to +0x1166 become retail's) and costs four
  slots, all through the capsule block at 208.97. It does not give r2, because `moving` falls to 1304 and to priority 6.
- 91: an empty `case` whose `break` goes where the default goes adds no edge to the switch; the object is unchanged.
- 92: with r1281 pushed first, the polygon case starts as in retail (`adds r1, <body>, #4` first, then the reloads), which the note had attributed
  to r2. But the registers of `GetBody()` and of the shape type are exchanged (r3 and r2): at 49 in place of 59 the costs of the two differ.
  So the order of the pushes is the cause of the shape of +0xf1a to +0xf34, and the exact frequency of the case block decides the register.

### Still different, with the next step

1. `GetBody()` in r2: one of
   - the head of 90 with the `moving` test at 2360 or more (it has 2355) and the capsule block at 209.5 or more (208.97): a quarter of a percent
     more behind the head of 90. Not the head itself (table above); look at what stands between the filter and the `moving` test, and at single units.
   - the head of 90 with the divisor 186 as in 69 to 72: r1153, the temporary of `slopedIsTop = info->low == kNoLow` in the shared sloped update,
     at cost 104 or less (now 160; the block of the update at 59 or less, now 80), or that assignment in a form without the temporary. By the model
     the slots of the two normals depend on that block, so calculate them first.
   - the head of 88 with only the polygon case below 59.5: the flag of `GetBody() && info->owner && isVehicle(info->owner)` at 50.2 to 51 percent
     (model: 105 slots, 272 neighbours, r2). No spelling known.
2. Slots 96 and 100, +0xc20, block order: unchanged from the last updates.
3. Do not repeat: factors above 1 at the head; an empty case in the type switch; `trace` in front of the type switch.

Tools checked this visit: nested against joined tests with a call (calculated for every head, 90 compiled), flags and their estimates (corrected),
member against accessor in the filter (calculated), case labels (91), a call in front of the switch (92), order of the tests (listing), early
exits and bools set in the block (calculated). The slot, allocno and block order models were rerun on 88 and are documented above.

### Predictions and results

**90: 88 with the joined vehicle test of attempt 56 at the loop head:
`if (info && GameObjectManager::isCharacter(this) && info->owner) { if (info->owner == getVehicle()) continue; }`** in place of the three nested
`if`. Written before the compile. The condition holds a call, so it is stored in a flag; the flag test has 29 percent because its arm starts with
the call of `getVehicle()` (dump of 56). The `continue` of the vehicle test gets 375.7 in place of 315.9 and everything behind the filter 0.9928
of today's frequency. The polygon case block (r1281, `&body->xf`) falls from 59.63 to 59.21, so it is rounded to 59 and the spill cost of r1281
falls from 144 to 120: priority 7, equal to `moving`, and the cheaper one is pushed first. Prediction: **`GetBody()` in r2 at +0x632 and +0xdf8**,
with the reloads from +0xf1a to +0xf34 behind it; 274 neighbours (272); 99 of 106 slots, wrong: 104 (r135), 120 and 124 (`circleRadius`, r1750),
136 to 144 (r1189, r1747, `useMesh`), because the capsule block falls from 210.49 to 208.97 (it has to stay at 209.5 or more). Size 7916.
The compile tests the corrected condition for r2 (see above) on the base of 88; attempts 69 and 70 had this head and r2, 71 to 88 have neither.

Result of 90: 7904 bytes, 594 different lines, 274 neighbours, 101 slots. Right: the frequencies (vehicle `continue` 376, `moving` test 2355,
polygon case 59, capsule block 209), the cost of r1281 (120, priority 7), the neighbours, and the wrong slots 104 and 136 to 144; `circleRadius`
and r1750 kept their slots. **Wrong: `GetBody()` is still in r1.** The prediction had left out that `moving` falls too: 1304 divided by 187 is
priority 6, so it is pushed before r1281. Saved as a patch because it has fewer different lines and the more natural head.

**91 (diagnostic, not a candidate): 88 with an empty `case 2: break;` at the end of the switch on the shape type in the `moving` arm.**
Written before the compile. 90 showed that r1281 at cost 120 is not enough when `moving` falls to priority 6. This form lowers only the polygon
case: if the empty case keeps its edge until the profile pass, the switch has four edges of 25 percent, the polygon case block has 44.7 in place
of 59.63, r1281 costs 96 (priority 5) and `moving` stays at 1320 (priority 7). Prediction: r1281 is pushed in front of `moving`, **`GetBody()`
takes r2 at +0x632 and +0xdf8**, and the reloads from +0xf1a to +0xf34, +0xf54, +0x14a4, +0x14d0 and +0x1618 become retail's; 105 slots; about
258 neighbours (the sloped arms move); size 7916. If the case is merged before the profile pass the object is that of 88. The compile decides
whether r2 alone repairs the places that the last three visits put down to it.

Result of 91: the object file of 88, byte for byte (7916, 605). The empty case is merged with the default before the profile pass; the switch
keeps three edges.

**92 (diagnostic, not a candidate): 88 with a `trace(RayTrace<int>::event)` call in front of the switch on the shape type in the `moving` arm.**
Written before the compile. 91 gave the object of 88, so the question of 91 is still open. The call gives the test `else if (shapes[i]->GetBody())`
69.83 percent in place of 85 (pointer and call), so the switch block has 147 in place of 179 and the circle and polygon case blocks 49.0 each;
nothing in front of them changes. r1281 then costs 96 (priority 5) and `moving` keeps 1320 (priority 7). Prediction: r1281 is pushed in front of
`moving`, **`GetBody()` takes r2 at +0x632 and +0xdf8**, the reloads from +0xf1a to +0xf34, +0xf54, +0x14a4, +0x14d0 and +0x1618 become
retail's; 105 slots; about 258 neighbours (model: the case blocks move); size about 7916.

Result of 92: 7888 bytes, 800 different lines, 258 neighbours, 101 slots. Right: the test has 69.83 percent, the case blocks 49, r1281 costs 96
and is pushed at place 222, `moving` at 244, `GetBody()` at 255, and the neighbours. Wrong: `GetBody()` takes r3 and the shape type r2
(retail: r2 and r3), and three slots of the case blocks move. The instructions from +0xf1a on have retail's order with r3 for r2.

## Update 2026-12-26 (r58-w2): review of the source against the listing, loop invariants, attempt 89, parked

Total attempts: 89. One of the six allowed attempts was used; no further form was justified. None matches. **Best form: still attempt 88**
([LevelObjectTestRay-attempt88.patch](LevelObjectTestRay-attempt88.patch)). 88 was rebuilt unchanged with dumps (7916 bytes, 605 lines, the same
object file) and with three more dumps (`loop2_invariant`, `cse2`, `init-regs`); that is no attempt. Call targets of 88 agree with retail
(`callees.py`; the one extra call of ours is the recursive call, which the tool does not count for retail).

| Attempt | Size | Different lines of 3410 | Prediction |
| --- | --- | --- | --- |
| 88 | 7916 | 605 | |
| 89 | 7888 | 868 | right (worse, as written before the compile) |

### What the review found

Retail's whole listing was read beside the source of 88. No statement, call or memory access is missing or extra, as the last visits said. Places
where the source of 88 is steered and not what an author would write, each with the reason it is there:

1. `if (info && info->owner == this) continue; if (info) { if (isCharacter) { if (info->owner) { if (... == getVehicle()) continue; } } }`: two tests
   of `info` and three nested `if`. West Coast Hustle's `CastRay` has `if (data) { if (data->owner == this) continue; ... }`. The joined form
   `isCharacter(this) && info->owner && info->owner == getVehicle()` would hold a call, so it would be stored in a flag (50 percent; see below)
   and put the code behind it at about 0.61 of today's frequency (calculated, not compiled). The nesting is therefore needed for the estimates, not shown by retail.
2. `b2Vec2 unusedStart;` and `b2Vec2 unused;` in the segment arm: no code, they only move SSA names.
3. Member against accessor: `->userData`, `->filter`, `->xf` (back hit and polygon case), `->radius`, `->shapeList`, `->sweepRadius`, `xf.R`,
   `xf.position` are members; `GetXForm()`, `GetLocalPosition()`, `GetNormals()`, `GetVertices()`, `GetVertexCount()`, `GetBody()`, `IsSensor()`,
   `GetType()`, `GetNext()` are accessors. In stock Box2D 2.0 the members are not public, so the mix is chosen for the name counts.
4. `polygon->GetBody()` in the first corner against `shape->GetBody()` in the other corners (one name).
5. `getPolygonShape(polygon)` and the second pointer test in front of the edge search (slots 204/208).
6. `bool onSlope`, tested once behind all arms, in place of a jump into the sloped update.
7. The three `trace(RayTrace<int>::event)` calls in the TestPoint arm (one at its start, one in front of the `continue` of each range test).
   They stand for calls that exist when the branches are estimated and leave no code.
8. `{ {` blocks around the height tests of the two sloped arms; `if (frontHit || backHit) {...} else { continue; }`.
9. `Vector3 step; step = direction;` and the declaration order of the four vectors (shown by slots and zero stores, see earlier updates).

Retail has 3 calls of `IntersectRayCapping` where the source has 8; cross-jumping joins six of them, as in 88.

### New findings (from the dumps of 88)

- **Which values live through the whole shape loop without a slot.** They are the constants that the RTL invariant pass (`loop2_invariant`)
  moves in front of the shape loop. The pass moves at most 8 invariants per loop with these flags (shown with a scratch function of 12 equal
  invariants: 8 moved, with and without an uninitialised variable). It takes the dearest first (cost 12: a float constant set straight into r1
  for a comparison) and then cost 4 in the order of the loop body. In 88: -999999.0f, 0.0f, 999999.0f, then 144 (offset of the user data),
  40 (offset of `isSensor`), and the three addresses sp+628, sp+992 and sp+860. Retail stores exactly these three addresses in front of the loop
  (slots 52, 80, 84), so its eight are the same eight: a fourth dear constant would push out the third address, and the 1.0f group is cheap
  because its first member in body order is the stack argument of the polygon's `TestSegment`.
  The body order is the dominator walk; by the order in the dump the sons are taken in reverse layout order, so the `moving` arm is visited
  first (inferred from one dump).
- After the pass, the copies into r1 are folded back to the constant (seen in the `cse2` dump), so -999999.0f and 999999.0f leave no pseudo.
  What stays through the loop without a slot: 144 (cost 7920), 40 (cost 3792) and 0.0f (cost 592, used only for stores). These exist in 88
  already. **So the "one more value without a slot" of the last update does not come from this pass**; no source form adds a ninth.
- **Why `GetBody()` is in r2 in retail.** The order in which ARM hands out registers is r3, r2, r1, r0. In retail the pseudo of `GetBody()`
  (r315) must be coloured after the type (r3) and before the argument `&body->xf` (inferred from the registers): it has no preference yet and
  takes r2, and the argument then takes r1.
  In 88 the argument is coloured first and pulls `GetBody()` to r1 through the copy. So r315 must be pushed after r1281, as the last update
  calculated. The same holds for `frontNormal` at +0xc20 (r3 then r2).
- **Why the code behind the sensor test has frequency 2372 and not 2727.** A condition that contains a call, even an inline accessor, is wrapped
  in a clean-up point and stored in a flag; the flag test gets 50 percent and the parts keep their estimates only inside. `IsSensor() && info->owner`
  is such a flag. After threading, the block behind it has the true 2727 (2371 + 356) but everything behind keeps 2372. The `moving` test is one of
  these blocks. The 2430 that the last update needs for it is 2372 times 1.0245, that is 51.2 percent in place of 50 at one test in front of it.
- Attempt 89 shows the other side: with accessors in the category filter the filter becomes a flag as well, the code behind it falls from 4743 to
  4161 and two spill slots disappear. **Retail's category filter holds no call.** It reads the three fields as members, or through a reference
  taken in a statement of its own (not compiled).

### Still different, with the next step

Unchanged from the last update: `GetBody()` in r1 (+0x632, +0xdf8, +0xf1a to +0xf34 and what follows), +0xc20, block order 272 of 289, slots 96/100.
What this visit adds for the next one:

1. Do not look for a ninth invariant or another slotless value. The lever for +0x632 is a cost: `moving` at 1368 or more (its test at 2430),
   or the block of the polygon's `TestSegment` one unit lower.
2. A factor of 1.0245 on everything behind one of the tests at the loop head was not in the list of factors tested so far (0.97 to 1.01).
   Check 1.02 to 1.03 in the model for the code behind the sensor test, behind the filter, and behind the character test, before any compile.
3. The reference form of the filter (`const b2FilterData& filter = shapes[i]->GetFilterData();` in front of the `if`) keeps the estimates and
   releases two names once. It is the natural form if the members are not public. Compile it only together with a calculation of the names.

Tools checked this visit: case order, nested against joined tests, member against accessor (89), helpers inlined late (the `trace` calls), flags
and early exits, loop invariants (new), register order of the allocator (new). The simulators were not rerun: no form with a predicted gain was found.

### Predictions and results

**89: 88 with `shapes[i]->GetFilterData().` in place of `shapes[i]->filter.` in the three parts of the category filter** (accessor
`const b2FilterData& GetFilterData() const`, as in Box2D 2.0 and in West Coast Hustle's matched `LevelObject::CastRay`, which has the same
filter expression). Written before the compile: the condition now contains calls, so the front end wraps it in a clean-up point and stores it
in a flag; the flag test has 50 percent, so the block behind the filter gets 4161 (4743 in 88) and everything behind it 0.877 of today's
frequency (`moving` test 2081, cost of `moving` about 1158). The three accessors release six more names in front of the loop head PHIs.
Expected: size 7908 to 7920, more than 605 different lines, `GetBody()` still in r1, some slots of the shape loop wrong. The compile tests
whether the form that is proved for the same expression in the other game fits here.

Result of 89: 7888 bytes, 868 different lines. As predicted: the profile dump has the flag (`retval.20`), the block behind the filter has 4161
and the sensor arm 2080; the frame loses two spill slots (retail's 104 and 132 are 100 and 124). Not kept, not saved as a patch.

## Update 2026-12-26 (r57-w2): reload rotation shows the case order, attempts 84 to 88, parked

Total attempts: 88. Five of the six allowed attempts were used; no further form was justified. None matches. **Best form: attempt 88**, saved as
[LevelObjectTestRay-attempt88.patch](LevelObjectTestRay-attempt88.patch) (a patch against the saved fragment).

| Attempt | Size | Different lines of 3410 | Slots right of 106 | Neighbours of 289 | Prediction |
| --- | --- | --- | --- | --- | --- |
| 83 | 7916 | 659 | 105 | 272 | |
| 84 | 7916 | 609 | 103 | 272 | registers of the circle case right, slots 176 and 184 wrong |
| 85 | 7920 | 628 | 100 | 272 | wrong |
| 86 | 7916 | 605 | 105 | 272 | right (605 lines) |
| 87 | 7916 | 674 | 105 | 272 | operand order right, registers wrong |
| 88 | 7916 | 605 | 105 | 272 | instructions right, line count wrong (603 predicted) |

88 differs from 86 in two instructions only, and both are now retail's. The count does not fall, because the block stands at another place than in retail
(+0x16da against +0x1b3a) and the comparison goes by position.

### Settled

- **The circle case comes before the polygon case** in the switch on the shape type. Shown by the reload rotation, and by the 38 lines from +0xe0e to +0xeb2 that became retail's in 84. The invariant argument of attempt 23 does not contradict it:
  the pass still moves the three addresses of the circle case first (dump of 84).
- **+0x14d0 is no separate cause.** The loads of `frontNormal` for `slopedContact` have retail's order in the insn chain; only the scratch registers are one step further. With r5 for y there is no dependence on the r4 of the flag, so sched2 puts
  the first `ldr` in front of the `lsls`. The same holds for +0xf54, +0x14a4 and +0x1618. All follow from the polygon case, which needs `GetBody()` in r2.
- **Frequency factor.** The most frequent block is the header of the shape loop itself, so no inner loop scales everything. The blocks before the loop (100), its exit (100) and the entry (44) are fixed. A factor of 0.97 on the loop body gives 100
  slots and 269 neighbours, 0.98 gives 100 and 272, 0.99 gives 99 and 272; 1.01 keeps 105 and 272. All blocks at 0.97 give 93 and 269. The 0.967 of the task is refuted. No factor for a single arm gives more than 272.
- The type switch has three equal edges (3333). Every other split loses neighbours.
- **Operand order at +0x1b4c.** Retail adds `end.x + start.x` and `start.y + end.y` for the obstacle capsule. The order follows the SSA versions, and two released names fewer give it (88). **Inferred:** that the missing pair is
  the accessor of the back-hit `TestSegment`. Any other single accessor between the loop head PHIs and the obstacle capsule may do the same; retail's code does not show which.
- The call targets of 88 agree with retail (`callees.py`).

### Still different, with the next step

1. **`GetBody()` at +0x632 and +0xdf8 (r1, retail r2), and with it everything from +0xf1a on.** In the shape loop region, the argument `&body->xf` (r1281, cost 144) is pushed after `GetBody()` (r315) and takes r1 first; the copy between them then
   pulls r315 to r1. The push of `moving` (cost 1320, 171 conflicts, priority 7) releases r315. Ways to turn the order, calculated from the dump of 84:
   - one more pseudo that lives through the whole shape loop and is spilled later than `moving` (cost of about 1376 or more). It would also turn +0xc20, where the priorities 72/19 and 72/18 become 72/20 and 72/19, both 3. **This is the only single cause
     found that explains both places** (inferred). It must leave no slot, so it would be a rematerialised value. 1.0f is unlikely: retail keeps its own register for it at +0xf26.
   - a cost of 1368 for `moving`, which needs its test in the loop at 2430 instead of 2372. That moves slots 140 and 144.
   - the polygon block at 29 instead of 30.
2. **Block order**, 272. In the model 283 needs small changes together: 253 at 8 (now 7.49999999), 296 at 13 (12.49999999), 229 at 9 (7) with 217 at 7, 16 at 24 (25), 256 at 0 (1). The first two sit exactly on a half; the rounding noise of
   predict.c decides, so any change of the estimates can turn them. An exact emulation of predict.c scanned 2212 single estimates and 130251 pairs: at most 274 for one and 276 for two, all with 105 slots.
   A `found` flag in the polygon arm gives no gain either.
3. **Slots 96 and 100**, unchanged. Slots 216 and 220 (`slopedContact`) have equal weights and the other order.
4. The `trace` calls in the TestPoint arm are still inferred. Windows for the branches in front of the two later ones, with 105 slots: 30 to 33 percent for the first test of the pair with `position.Z + step.Z`, 51 to 52 for its second test,
   30 to 35 for `low == kNoLow` below it, 51 to 54 for `high == kNoHigh`, each 274 neighbours against 272. 29 percent (a call) lies just outside. 30.17 (pointer test and call) lies inside, but there is no pointer test.

Tools checked: case order (used), nested against joined tests (used), positive against negated tests (used), member against accessor (used), loop head and edge loop forms, switch splits, flags and early exits (only calculated, no gain).

### Predictions and results

**84: 83 with `case 0` (circle) in front of `case 1` (polygon) in the switch on the shape type.**
Reload hands out r0 to r5 in rotation along the insn chain. In 83 the type test takes r5, the polygon case follows with r0, r2 (r1 is busy), and the
circle case comes last and starts with r1. Retail starts the circle case with r0 (+0xe0e), directly after the r5 of the type test, and ends it with r1.
The polygon case goes on from there with r2 for the slot at sp+72 (+0xf1c). So the circle case comes first in retail's chain.
Prediction: 105 slots, 272 neighbours (model with renumbered blocks, unchanged), same size; the reload registers from +0xe0e to +0xeb2, +0xf1a to +0xf34,
+0xf54 and +0x14bc to +0x14e6 become retail's. `GetBody()` at +0x632 and +0xdf8 may stay in r1. Against it: the loop invariant argument of attempt 23.

Result of 84: 7916 bytes, 609 different lines (659), 3410 compared. The circle case (+0xe0e to +0xeb2) is retail's in every register, the 38 lines
that differed there are gone. 103 slots, 272 neighbours: the X and Z parts of `slopedNormal` (176 and 184) are exchanged, not predicted. The polygon
case is still one step off, because `GetBody()` is in r1 and not in r2.

**85: 84 with three tests of the `moving` arm written the positive way: circle `intersect(...) && fraction < closest`, polygon
`if (fraction < closest) {...} continue;`, and `GetBody()->xf` in place of `GetXForm()` for the polygon's TestSegment.**
Reason: the scalar parts of `slopedNormal` take the names released by `forwprop1`, from the end of the function backwards. With the circle case first,
four more names lie before the circle's `b2Mul` temporaries (two negations, two copies of `&body->xf`), so the parts get other versions. Without them
the sequence is again the one of 83.
Prediction: `slopedNormal` takes 608/1844, 1324/607 and 1843/1323 (Z, Y, X), slots 176 and 184 are right again (105), 272 neighbours, registers as in 84.

Result of 85: 7920 bytes, 628 different lines, 100 slots, 272 neighbours. Wrong prediction. `if (fraction < closest) {...} continue;` gives the two
parts of `contact` one PHI more each, because the `continue` leaves a prediction statement in the join. So all later names move by two.

**86: 85 with the negated `if (!(fraction < closest)) continue;` of 84 again, and the polygon's TestSegment test positive around the case body
(`if (TestSegment(...)) {...} break;`).** The join behind it ends in `break`, which leaves no statement, so no PHI is expected.
Prediction: `slopedNormal` takes 608/1844, 1324/607, 1843/1323 (numbers of 84), 105 slots, 272 neighbours, 7916 bytes, registers as in 84.

Result of 86: 7916 bytes, 605 different lines, 105 slots, 272 neighbours, `slopedNormal` as predicted.

**87: 86 with the vehicle's `intersect` test joined like the circle's (`intersect(...) && fraction < closest`) and `shapes[i]->GetBody()` in place of
`shape->GetBody()` for the circle.** Reason: retail adds `end.x + start.x` but `start.y + end.y` for the obstacle capsule (+0x1b4c). GCC puts the lower
SSA version first, so `start.x` has a higher version than `end.x`. In the list of free names that needs exactly two released names fewer in front of
these four, behind the names of the loop head PHIs. The two changes release one name less each.
Prediction: versions 319, 320, 1786, 279 for start.y, start.x, end.y, end.x; only the two argument moves at +0x1b4c change, 603 different lines,
105 slots, 272 neighbours.

Result of 87: 7916 bytes, 674 different lines, 105 slots, 272 neighbours. The versions are 320, 321, 1790 and 280, and the argument moves at +0x1b4c are
retail's. The predicted numbers were 319, 320, 1786 and 279, so the order was right and the numbers were not. The predicted 603 lines were wrong: `GetBody()` now
lives on into the circle case and moves to r5, and fp and r9 are exchanged in the edge search. Not kept. Two changes were made at once, so the split
between them is inferred.

**88: 86 with the member `shapes[i]->GetBody()->xf` in place of `GetXForm()` for the back-hit `TestSegment`.** An accessor that returns the address of a
member releases two names more than the member, so this one place gives the two names fewer that 87 looked for, behind the loop head PHIs and in front
of the obstacle capsule. The polygon case uses the member already.
Prediction: `end.x` gets a lower version than `start.x`, `start.y` a lower one than `end.y`; only the two argument moves at +0x1b4c change, 603
different lines, 105 slots, 272 neighbours, 7916 bytes.

Result of 88: 7916 bytes, 605 different lines, 105 slots, 272 neighbours. The versions are 319, 320, 1785 and 279. Exactly the two argument moves changed,
as predicted; the line count was predicted wrongly.

## Update 2026-12-26 (r55-w2): the released names behind the shape loop, attempts 78 to 83, parked

Total attempts: 83. All six allowed attempts were used. None matches. **Best form: attempt 83**, saved as [LevelObjectTestRay-attempt83.patch](LevelObjectTestRay-attempt83.patch) (a patch against the saved fragment).
The other 73 functions of the unit are the same as with 77. "Slots" counts the 106 modelled pseudos; "neighbours" is the block order against the 289 pairs of retail.
From 78 on the X part of `closestNormal` has to be the one in the zero register, so 101 of 106 on 77 is the number to compare with (103 with the looser count used before).

| Attempt | Size | Different lines of 3410 | Slots right | Neighbours |
| --- | --- | --- | --- | --- |
| 77 | 7916 | 704 | 101 | 272 |
| 78 | 7916 | 679 | 100 | 272 |
| 79 | 7904 | 703 | 100 | 269 |
| 80 | 7904 | 699 | 98 of 105 | 272 |
| 81 | 7920 | 666 | not comparable | not comparable |
| 82 | 7916 | 671 | 102 | 272 |
| 83 | 7916 | 659 | 105 | 272 |

In 83 all blocks pair with retail (351 pairs) and no instruction is left over, apart from order, registers and layout.

### Settled

- **Zero stores and slots 108 and 176 to 192** (point 1 of the last update). The six stores at +0x480 and the six in the copy near +0x1eb2 have retail's order and slots. The loop head PHIs take the names that `forwprop1` releases, in reverse statement
  order from the end of the function. Counted from the dumps: an accessor that returns the address of a member releases two names more than the member itself; one that returns an array member (`GetNormals()`) three more;
  `GetBody()` on a `b2PolygonShape*` or `b2CircleShape*` one for the conversion to `b2Shape`; every `!call(...)` in a condition and every loop condition one.
  With this count the order of 80, 81 and 83 was calculated correctly before the compile (82 was off by one name: the loop condition was not in the count yet). The form that gives retail's order: `GetNormals()` in the edge search, `GetXForm()` and `GetLocalPosition()` for the circle and the capsule, `GetXForm()` for
  the shape tests, the declarations in pairs (`contact; closestNormal; slopedContact; slopedNormal;`), and one name fewer between the edge search and the first corner.
- The accessors are those of Box2D 2.0. **Inferred:** which calls use them, the order of the declarations, and `polygon->GetBody()` in place of `shape->GetBody()` in the first corner. The last one only stands for "one released name fewer";
  retail's code does not show where it is missing. By calculation the second or third corner would do as well. A named `bool` for the nested `TestRay` (81) also gives the order, but costs an `eors`, `lsls` pair that retail does not have.
- **Slots 40 and 52** (point 4): `ray` through the two-float constructor. `operator-` numbers its two differences the other way round.

### Still different, with the next step

1. Block order, 272 of 289. The frequency 184 for the block that tests `backHit` (point 2 of the last update) is a false lead: every value from 180 to 190 gives the same gain, only while the back-hit arm stays as it is, and only because it changes the
   order of equal keys in the heap of `bbro`. No source form needs to be looked for. The model reaches 283 of 289 with three or four blocks changed by one or two units, for example 143 at 17, 256 at 0 and 265 at 1 with `ground > closest` at 45 percent.
   What is left are therefore small differences in the estimates, not a missing arm.
2. Slots 96 and 100. The address of `reversed` weighs 88 (four references in the block before the loop, one at the back-hit test). Retail puts the two capsule values of block 203 (42 + 42) in front of it. In the model this needs all of: block 203 at 220 to
   229 (210 now), the block before the loop below 100, and one unit less for r135. No source form is known.
3. Order of single loads. Two causes were found in the allocator dump of 78:
   - +0x632, +0xdf8 and everything up to +0xf34: `shapes[i]->GetBody()` in front of the type switch is in r1, in retail in r2. It takes r1 because the argument `&body->xf` of the polygon case is coloured before it. That argument would come after it
     if the block of the polygon case had frequency 29 or less (30 now). The moves and reloads that follow go round the registers from there.
   - +0xc20: `frontNormal.x` and `frontNormal.y` have r2 and r3, in retail r3 and r2. Their spill priorities are 72/19 and 72/18, so 3 and 4 after rounding. With equal values the order turns round; that needs the front-hit block outside of 90 to 99
     (92 now) or one conflict fewer.
   Both are frequencies again, so points 1 to 3 may share a cause. In the model (208 to `continue`) or (206 to the capsule code) at 51.2 percent fixes the first. +0x14d0 was not analysed.
4. The three `trace` calls in the TestPoint arm are still inferred. Without the last one (79) three neighbours are lost.

### Predictions and results

Predictions, written before each compile:

- **78** = 77 with three changes that show in different places. (a) `b2Body::GetXForm()` and `GetPosition()` that return references, as in Box2D 2.0, used for the TestPoint and TestSegment
  arguments and for `bodyPosition`; (b) `slopedNormal` declared before `closestNormal`; (c) `ray` built with the two-float constructor in place of `operator-`.
  SSA: an accessor that returns a reference releases two more names (one about 1450, one about 1850). With (a) and (b) the calculated order of the loop head PHIs is sY, cY, cZ, sX, sZ, cX, which is retail's, and T3 stays.
  So the zero stores at +0x480 and +0x1eb0 take retail's order and X of `closestNormal` shares the zero register (108). Slots: 98 or 103 of 106, because three pseudos of each vector have equal weight (20) and (b) turns the order
  of their pseudo numbers round; one unit less for `closestNormal` gives 103. (c) should exchange 40 and 52 (+2). Neighbours: 272, unchanged.
- **Result of 78**: 7916 bytes, 679 different lines, 100 of 106 slots, 272 neighbours. (c) worked: 40 and 52 are right. (a) with (b) did not: the loop head versions rise cX, cY, cZ, sX, sY, sZ. The calculation had missed that `shape->GetBody()` on a
  `b2PolygonShape*` also releases a name for the conversion to `b2Shape` (`D.5206 = &shape->D.3915`). With this name counted, the calculation gives the order of 78 exactly.
- **79** = 78 with (a) `bodyPosition` back to the member and `GetNormals()` (Box2D 2.0 has it beside `GetVertices()`, which the source already uses) in the edge search; (b) without the third `trace`, the one in the arm for a falling ray.
  SSA: sY, cY, cZ, sX, sZ, cX, so the six zero stores take retail's order. Slots: (b) takes one unit from block 180, the weight of `closestNormal` falls to 19 and 176 to 192 are right: 105 of 106, only 100 left. Neighbours: 269 (three fewer than 78).
- **Result of 79**: 7904 bytes, 703 different lines, 100 of 106 slots, 269 neighbours. (b) lowered blocks 176 and 180 together (both 78), so both vectors weigh 19 and nothing is gained; the third `trace` stays. (a) An accessor that returns an array member
  releases four names, not two (`&shape->normals[0]` three times and the sum), so the order was again that of 78.
- **80** = 78 with (a) `GetNormals()` in the edge search, `GetXForm()` and `GetLocalPosition()` for the circle and the capsule (both in Box2D 2.0), `bodyPosition` from `polygon->GetBody()->xf.position`; (b) the declarations in pairs:
  `contact; closestNormal; slopedContact; slopedNormal;`. SSA (corrected count): sY, cY, cZ, sX, sZ, cX. Slots: `closestNormal` is declared before `slopedNormal`, so its pseudos have the higher numbers and 176 to 192 are right with equal weights:
  105 of 106, only 100 left. Zero stores at +0x480 and +0x1eb0 exact. Neighbours 272.
- **Result of 80**: 7904 bytes, 699 different lines, 98 of 105 slots, 272 neighbours. The six zero stores at +0x480 and +0x1eb0 and the slots 108 and 176 to 192 are exact, as calculated. New damage: `polygon->GetBody()` for `bodyPosition` is another
  expression than `shape->GetBody()` for PRE, so the body is no longer shared with the edge search (one block fewer, slots 28, 32, 40, 64 around the edge search wrong). `bodyPosition` must come from `shape`.
- **81** = 80 with `bodyPosition` from `shape->GetBody()->xf.position` again and the result of the nested `TestRay` in a named bool. The name has to go somewhere before `closestNormal` in the list: `!TestRay(...)` inside the condition releases one name
  (`D.5277 = !D.5276`), a named bool does not. SSA order as in 80. Slots: 105 of 106 (only 100). Neighbours 272. Size 7916.
- **Result of 81**: 7920 bytes, 666 different lines, 41 of 106 slots by the block comparison (two blocks no longer pair, so this count and the neighbours are not comparable). The SSA order is again exact, and the region around the edge search is
  back to that of 78. But GCC does not fold the named bool into the branch: `eors; lsls; cmp` where retail has only `cmp`. So the name has to go elsewhere.
- **82** = 81 with `!TestRay(...)` in the condition again and `shape->vertexCount` in place of `shape->GetVertexCount()` in the loop condition of the edge search. The call wraps the condition in a clean-up point and releases `retval.70`; the member does not.
  SSA order as in 80. Slots: 105 of 106 (only 100). Neighbours 272. Size 7916.
- **Result of 82**: 7916 bytes, 671 different lines, 102 of 106 slots, 272 neighbours. The member releases a name as well (`D.5208 = D.5207 > edge`, as every loop condition does), so the order was that of 80 moved by one name. The slots, the size
  and the blocks around the edge search are right again, which confirms `shape` for `bodyPosition`.
- **83** (last attempt) = 82 with `GetVertexCount()` again and `polygon->GetBody()->xf` in the first corner. `polygon` is a `b2Shape*`, so the call needs no conversion and releases one name fewer. The body is loaded there on its own (no PRE partner), and `shape` and
  `polygon` share one register, so no other code changes. SSA order as in 80. Slots: 105 of 106 (only 100). Neighbours 272. Size 7916.
- **Result of 83**: 7916 bytes, 659 different lines, 105 of 106 slots, 272 neighbours, as predicted. The six zero stores and slots 108 and 176 to 192 are exact.

## Update 2026-12-26 (r53-w3): one flag behind the shape tests, attempts 73 to 77, parked

Total attempts: 77. Five of the six allowed attempts were used; for the sixth the dumps justify no form. None matches. **Best form: attempt 77**, saved as
[LevelObjectTestRay-attempt77.patch](LevelObjectTestRay-attempt77.patch) (a patch against the saved fragment). It keeps 3 `trace` calls (72: 4). The other 73 functions of the unit are the same as with 72.
"Slots" counts the 106 modelled pseudos and accepts either part of `closestNormal` in the zero register; "neighbours" is the block order against the 289 pairs of retail.

| Attempt | Size | Different lines of 3410 | Slots right | Neighbours |
| --- | --- | --- | --- | --- |
| 72 | 7916 | 755 | 93 | 267 |
| 73 | 7916 | 749 | 93 | 267 |
| 74 | 7916 | 719 | 101 | 270 |
| 75 | 7912 | 829 | 82 | 229 |
| 76 | 7916 | 727 | 103 | 269 |
| 77 | 7916 | 704 | 103 | 272 |

In 77 all blocks pair with retail (351 pairs) and no instruction is left over, apart from order, registers and layout.

### Settled

- T3 (operand order of the two comparisons with `contact`): the `continue` form of 73.
- Slots 64/68 and 176/184, and the `trace` at `closest > fraction`, had one cause: a flag that is tested once behind all arms (74). The source form with `onSlope` is inferred; what is supported are the two frequencies it leaves.
- Slots 204/208: two pointer tests in front of the edge search (75 b, 77).
- The TestPoint arm needs a pass rate of about 0.35 for its range tests, and 0.71 behind that. A late-inlined helper with early returns gives this without any `trace`, but its operand orders contradict retail (76).

### Still different, with the next step

1. Slots 108 and 188: X of `closestNormal` shares the zero register in retail, Y in ours. The copies at +0x480 and +0x1eb0 are stored in falling order of the SSA versions of the loop head PHIs. Retail stores cX, sZ, sX, cZ, cY, sY
   (c = `closestNormal`, s = `slopedNormal`), so its versions rise in the order sY, cY, cZ, sX, sZ, cX. The versions are names released by `forwprop1`, taken from the end of the function backwards (address and `bool` temporaries such as
   `&shape->normals[edge]`, `i < count`, `!TestSegment(...)`). With the sequence of 74 no declaration order, order of the parts or number of PHIs (2 to 4 for each part) gives retail's order (calculated).
   Retail therefore releases other names, probably in the code behind the shape loop. Look there for a different use of accessors.
2. Block order: if the block that tests `backHit` after a failed `frontHit` had frequency 184 (92 now, the box code has 183), five more neighbours would be right (277, model on 77; 200 is too high). No form is known that gives it the full
   frequency of the box code. This is the largest single point left.
3. Four ties or roundings by one: `ground > sloped` against `closest > sloped` (the second `if (hitPoint)` at 61 percent or less, or one more for the other block), +2; blocks 16 and 11, +1; blocks 256 and 264/282.
   In the model on 77 they do not add up with point 2.
4. Slots 40 and 52: `segment.p2.x` and `segment.p2.y` have equal weight, and the order of their pseudos is the reverse of retail's. The loads are in retail's order.
5. Slots 96 and 100: the spilled register of the capsule block (weight 88) has 96, retail 100.
6. Order of single loads at +0xc20, +0xe1c, +0xe3c, +0xe6e, +0xf1a, +0xf54 and +0x14d0.
7. The three `trace` calls in the TestPoint arm (one at its start, one in front of each `continue` of the range tests) are still inferred.

### Predictions and results

Predictions, written before each compile:

- **73** = 72 with `if (!(fraction < closest)) continue;` in front of the assignments in the last `else` of the polygon case. Retail's not-taken edge of that comparison (+0x1610) goes to the shared
  copy block in front of `++i` (+0x508), like ours, so the listing allows the form; `continue` keeps 50 percent. `contact` then has 5 PHIs per part and the one of the edge search is the third. In the sequence of released
  names (`y`: 852, 850, 1840, 1552, 828; `x`: 826, 798, 1833, 1467, 766) that gives 1840 and 1833, a few less because fewer names exist. Both are above the sums (about 1440), so T3 goes in both comparisons.
  Slots 93 of 105, 267 neighbours, both unchanged.
  Result: 7916 bytes, 749 different lines. As predicted: both comparisons with `contact` have retail's operand order (T3 is gone), 93 slots, 267 neighbours. Only which part of `closestNormal` shares the zero
  register changed (Y again).
- **74** = 73 with a flag in place of `goto slopedHit`, and without the `trace` at `closest > fraction`: the two arms that miss the cap set `onSlope = true`, and behind all arms stands
  `if (onSlope) { if (fraction < sloped) {...} } else if (closest > fraction) {...}`. Reason: the slots 176 to 192 need the block that assigns `slopedNormal` to weigh as much as the one that assigns `closestNormal`,
  and slot 64 needs one more counted reference of `slopedIsTop`, which stands in the same block. Both follow if that block has frequency 70 to 109 (1 now). A joined flag test (317, half for each arm, 50 percent for each comparison)
  gives 79 for both blocks, and jump threading removes the test but leaves the two frequencies. Model on 73 with these numbers: 101 of 105 slots (left: 40, 52, 100, and 204/208), 270 neighbours, whichever part of
  `closestNormal` shares the zero register.
  Result: 7916 bytes, 719 different lines. As predicted: 101 slots and 270 neighbours; slots 64, 68 and 176 to 184 are right. The parts of `closestNormal` are still exchanged (108, 188).
- **75** = 74 with two changes that show in different places. (a) The whole last arm (both ends inside the shape) as a static function `intersectRange` that is called once and returns `false` for a miss; no `trace` is left.
  GCC estimates such a function before it inlines it: the call gives 71/29 at the first TestPoint test, and every early return gives 39 percent. The model needs 33 to 38 for the blocks behind the range tests and 25 or 26 for the
  second capping test; the helper gives 37 and 26. So the neighbours stay at 270 although all three calls go. Unknown: the join behind the arms gets about 100 from this arm in place of 48.
  (b) `polygon` is tested by the caller and `getPolygonShape` tests only the type. Two pointer tests of 85 percent stand in front of the edge search in place of one, so that region has 0.85 of its frequency and
  `contact$x` falls below `useHeightMap`: slots 204 and 208 change places, 103 slots.
  Result: 7912 bytes, 829 different lines, 82 slots, 229 neighbours. (b) is right: 204 and 208 are correct. (a) is wrong: a static function with one caller and this size is inlined in the first round, before the estimates,
  so the arm gets 50 percent everywhere and no early return estimate.
- **76** = 75 with the same helper as a static member of an `extern template` class (the known way to get a function inlined after the estimates; inferred). Now the predictions of 75 (a) and (b) should both hold: 103 slots,
  270 neighbours, no `trace`.
  Result: 7916 bytes, 727 different lines, 103 slots (one more pair, 108/188, is exchanged as before), 269 neighbours, no `trace`. The estimates are as predicted. But three comparisons change their operand order: retail has
  `high < position.Z` (+0xdb6), `low < position.Z` (+0x150a) and `sum > high` (+0xec0 to +0xed6), 76 has them turned round. GCC puts the lower SSA version first when it folds the copied statements, and in a function
  that is inlined late the names of the loads of `position.Z` are made before the one of `high`. By-value parameters `low` and `high` would repair these three and turn `sum < low` (+0xda4) round (calculated, not compiled).
  So the range tests did not stand in a late-inlined function in retail; the three `trace` calls stay until another source is found.
- **77** = 74 with only (b) of 75. Prediction: 103 slots, 270 neighbours, no operand order changes, fewer than 719 different lines.
  Result: 7916 bytes, 704 different lines, 103 slots, 272 neighbours (two more than predicted; the cause was not looked for), no new operand order difference.

## Update 2026-12-26 (r52-w2): most `trace` calls removed, the version rule behind T3, attempts 67 to 72, parked

Total attempts: 72. **The saved source is still attempt 52.** All six allowed attempts were used and none matches. The best base is now attempt 72, in
[LevelObjectTestRay-attempt72.patch](LevelObjectTestRay-attempt72.patch) (a patch against the saved fragment). It keeps 4 of the 10 `trace` calls of 65.
52 still has fewer different lines (702 against 755) and more equal instructions (3050 against 3015); 72 is ahead in fully equal instructions (2881 against 2879),
stack operands (560 against 524) and size (7916 against 7920). In size, equal and fully equal instructions 69 is better than 72 (7908 bytes, 3029, 2885).

| Attempt | Change | Predicted | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Model slots of 105 | Model neighbours |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 65 | baseline, not compiled again | | 7896 | 3054 | 767 | 2855 | 502 of 636 | 80 | 265 of 290 |
| 67 | 65 with the category filter as one joined condition, `if (categoryBits == 0 && (groupIndex != index + 1 \|\| maskBits == 0)) continue;`, without `trace`; sensor test nested, `if (IsSensor()) { if (info->owner) continue; }` | worse, 76 slots, 258 neighbours. Right | 7892 | 2942 | 1020 | 2719 | 454 of 612 | 76 | 254 of 290 |
| 68 | 65 with the joined filter of 67 and the joined sensor test of 65; height test of the `moving` arm as two direct `if (a \|\| b) continue;` instead of the flag `outside`; no `trace` behind it or in front of the `switch` | model of the parts: 89 slots, 258 neighbours. Slots right, neighbours better | 7916 | 3003 | 838 | 2854 | 528 of 624 | 89 | 264 of 290 |
| 69 | 68 without the `trace` calls at `maxTop`, at the front-hit `else` of `backHit` and at back hit `high < position.Z` | 89 slots, 273 neighbours. Slots right | 7908 | 3029 | 747 | 2885 | 541 of 632 | 89 | 269 of 289 |
| 70 | 69 with the edge normal comparison inlined late (`compareEdge`, inferred) | T3 changes sides, about 60 percent sure. The two extra moves go, but `contact` and `slopedContact` lose their slots and the loop exit changes | 7896 | 3017 | 757 | 2878 | 539 of 631 | 86 | 265 of 289 |
| 71 | 69 with the vehicle test of 55 at the loop head: nested `if (info) { if (isCharacter(this)) { if (info->owner) { if (info->owner == getVehicle()) continue; } } }` | code behind the filter 1.007 times as frequent, 93 slots, 271 neighbours. Slots right | 7920 | 3015 | 765 | 2876 | 555 of 632 | 93 | 267 of 289 |
| 72 | 71 with `contact` and `slopedContact` declared before `closestNormal` and `slopedNormal` | `contact$y` gets version 1552 and takes retail's order, `contact$x` gets 766 and does not. Exactly right | 7916 | 3015 | 755 | 2881 | 560 of 632 | 93 | 267 of 289 |

The predictions of 68 and 69 are the model scores calculated before the compile; those of 70 to 72 were written down in words as well.

### Findings

- **The sensor test is joined in retail.** With the nested form the block `info->low == kNoLow` (+0x534) is no longer a threaded copy at the end of the insn chain. Reload then hands out
  the registers in another order and the `ldr r1, [sp, #40]; adds r0, r3` at +0x54e is lost.
- Six `trace` calls of 65 have no purpose: `maskBits`, behind `outside`, in front of the `switch`, `maxTop`, front-hit `else` of `backHit`, back hit `high < position.Z`. Natural conditions give the same or better slots.
- Four are left, all inferred: the start of the TestPoint arm, the two range tests of that arm, and `closest > fraction`. In the model on 71 the first at 50 percent costs 3 slots and 27 neighbours, the two range tests
  0 slots and 8 neighbours, the last 4 slots and no neighbour. The first at 61 percent with natural range tests gives 93 slots and 265 neighbours, so one unknown cause may replace three calls.
- **T3 (order in the comparison with `contact`) is explained.** `forwprop1` releases 49 names. `esra` creates the PHI names of the scalarised variables variable by variable in declaration order, each in block order, and takes
  the released names in a fixed sequence: 1847, 1616, 852, 850, 1840, 1552, 828, 826, 798, 1833, 1467, 766, 764, 734, 732, 721, 726, 724, 722, 194, 677, ... The sequence was the same in 71 and 72. `delta` takes the first two. The sums have the versions
  1438 and 1445, so both parts of `contact` need one of 1840, 1552, 1833, 1467 for the PHI of the edge search. `contact` has 6 PHIs per part and that PHI is the fourth, so in 72 `y` gets 1552 and `x` gets 766.
- `contact` is scalarised early in retail. In 70 it is scalarised late and its slots come out in the wrong order.
- The declaration order also decides which part of `closestNormal` shares the zero register: Y in 71, Z in 72, X in retail (slot 108).

### Next step

1. Start from 72 and remove the PHI of `contact` behind `if (fraction < closest)` in the last `else` of the polygon case (block 295 in 033t), for example with `if (!(fraction < closest)) continue;` in front of the
   assignments. Then `contact` has 5 PHIs per part, the PHI of the edge search is the third, and by the sequence above the two parts get 1552 and 1467: both comparisons would take retail's order. Calculated only, not compiled;
   it assumes that the sequence of released names does not change.
2. Slots 64 and 68 (`slopedIsTop` 188, `maxTop` 190): 39 percent at `maxTop < top` gives 95 slots with the same order. No natural source is known; `std::max` was tried in 54.
3. Slots 176 to 192: `slopedNormal` needs a higher weight than the two parts of `closestNormal` that do not share the zero register (13 against 21 now).
4. Block order: 238, 71, 16, 93, 110 to 119, 165, 174, 105, 220, 250, 251, 255, 263, 281.

## Update 2026-12-26 (r51-w3): complete difference table, attempts 61 to 66, parked

Total attempts: 66. **The saved source is still attempt 52.** All six allowed attempts were used and none matches. The best new form is attempt 65, in
[LevelObjectTestRay-attempt65.patch](LevelObjectTestRay-attempt65.patch) (a patch against the saved fragment). It beats 52 in equal instructions (3054 against 3050) and is
behind it in different lines (767 against 702) and fully equal instructions (2855 against 2879), so 52 stays saved. Continue from 65: two of its three changes remove differences that exist before allocation.

### Differences that do not come from registers, slots or block places

Both control flow graphs were walked in step. For 57 and 65 they are isomorphic and no instruction of either side is left over. **No comparison, call or memory access is missing in the source.** Offsets are retail's.

| Entry | Retail | Attempt 57 | First present in | State |
| --- | --- | --- | --- | --- |
| T1, 29th `__aeabi_fcmpeq` | +0x13f8 (0x2a0fec) is a second copy of +0xc88 (0x2a087c): `low == kNoLow`, slot 92 against 0xc97423f0, then `bne` to the IntersectRayCapping call. It ends the block of the front hit without back hit (`position.Z + step.Z > high`, `high < entry`) | one copy | 193r.bbro (inferred: the copies are textually identical and block copying there is the known cause) | open; not a source comparison. 52 has its own extra copy, of the `__aeabi_fcmpgt` at +0xffc |
| T2, edge loop latch | +0x1c18: `cmp edge, count; bge` | `cmp count, edge; ble` | 075t.dom1 | **gone in 65** |
| T3, comparison of the edge normal | +0x16aa, +0x16d0: `fcmpeq(sum, contact)` | `fcmpeq(contact, sum)`, one more `adds r1, r0, #0` each | 034t.copyprop1 | open |
| T4, load order behind the edge search | +0x16e2 to +0x1708: body.x, p1.x, body.y, p1.y, p2.x, p2.y (partly inferred from the reload registers) | y before x for each vector | 033t.esra | **gone in 64** |
| T5, order or register only | +0x630, +0xc30, +0xe20 to +0xe6e, +0xf1a to +0xf34 (one more `mov r0, sl`), +0xf54, +0x14d4 | same operations | 178r.ira or 196r.sched2 (inferred; not separated per place) | open |

T2 and T3 are the order of two SSA names in a comparison: GCC puts the lower version first. Versions of released names are reused, so the order depends on how many names earlier passes released. In ours the `contact` names
are reused ones (607 or 610) and the sums are new (about 1450). Retail needs the sum's version below the one of `contact`.

Size of 65 against retail, by instruction class: calls and far branches (`bl`) 525 against 528 (-12 bytes, one of them T1), conditional branches 184 against 185 (-2), other instructions 2553 against 2555 (-4),
padding -2, literal pools +8. Sum -12, which is 7896 against 7908.

### Attempts

| Attempt | Change | Predicted | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Exact neighbours of 290 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 57 | baseline, not compiled again | | 7896 | 3028 | 805 | 2832 | 495 of 625 | 258 |
| 61 | 57 with `else if (polygon) { if (polygon->GetType() == 1)` | 263 neighbours, 75 of 101 pseudos in the right slot. Order nearly right (262), but the loop code changed and moved away from retail | 7816 | 2724 | 1434 | 2472 | 475 of 593 | 262 |
| 62 | 61 with the edge search as `while (edge < count && !(...)) ++edge;` | no prediction was made | 7788 | 2722 | 1420 | 2473 | 475 of 593 | not comparable, other graph |
| 63 | 57 with `normal.x == contact.x && normal.y == contact.y` written out | frequency 2 behind the loop, 263 neighbours; T3 open. Wrong: the frequency stays 4 | 7888 | 3022 | 825 | 2823 | 491 of 625 | not comparable, other latch |
| 64 | 57 with `toBody = bodyPosition - segment.p1` and `ray = segment.p2 - segment.p1` computed before the test of bit 6 | T4 gone, block order unchanged. Right | 7896 | 3034 | 793 | 2844 | 499 of 626 | 258 |
| 65 | 64 with `else if (b2PolygonShape* shape = getPolygonShape(polygon))`, a helper that returns the cast pointer or 0 | frequency 6 behind the loop, 266 neighbours, 80 pseudos right. Right except for the rounding of blocks 263 and 281 (2, not 1) | 7896 | 3054 | 767 | 2855 | 502 of 636 | 263 |
| 66 | 65 with the edge search in a function `findEdge(shape, contact)` | not inlined early, so frequency 5, 265 neighbours, T3 perhaps gone. Wrong: it is inlined in the first round, the order stays that of 65 and T2 comes back | 7896 | 3053 | 768 | 2854 | 502 of 636 | 263 |

The neighbour counts use the exact block pairing of the walk, which corrects some places of the older retail order. They must not be compared with the counts of older sections.

### Findings

- T4 is explained by the source form of 64: the two differences are formed from the stored vectors before the test and moved into the arm by the compiler. The names are inferred.
- `getPolygonShape` is inferred. It is supported by two independent effects, the block order behind the loop and the operand order of T2, but T2 also reacts to unrelated changes (66).
- Blocks 263 and 281 (`|= 0x80`, `edge + 2`) and 255 stand in the wrong place in 65, because their frequency is 2. It must round to 1, so the code behind the loop needs slightly less than the present 6.
- Model on 65, not compiled: a call estimate (69.83 percent) at `vehicle->collisionMeshData`, or 29 percent on 46 to 48, or 71 percent on 48 to 49, gives 90 of 105 pseudos in the right slot instead of 80 with the same order. 46 to 48 at 29,
  65 to 66 at 71, 93 to 237 at 29 and 104 to 105 at 29 percent together, with blocks 262, 263, 280 and 281 at 1, give 93 and 267 neighbours. No natural source is known for any of them.
- T1 needs the edge between blocks 93 and 94 at a frequency of 10 or more (7 in 57), by the copy rules of bbro (inferred).

### Next step

Start from 65. First find a natural form that lowers the reused `contact` names or raises their version (T3), judged in 034t.copyprop1. Then look for the estimate at the loop head (46 to 48) that corrects slots 32, 52, 88 and 92.

## Update 2026-12-26 (r48-w5): the loop head, attempts 55 to 60, parked (older)

Total attempts: 60. **The saved source is still attempt 52.** All six allowed attempts were used and none matches. No new form beats 52 in its totals, but the new base
explains more with less: attempt 57 has 10 `trace` calls where 52 has 31, and stands in
[LevelObjectTestRay-attempt57.patch](LevelObjectTestRay-attempt57.patch) (a patch against the saved fragment).

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Slots right | Neighbours / longest run of 290 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 52 | saved form | 7920 | 3050 | 702 | 2879 | 524 of 637 | 32 of 36 | 252 / 268 |
| 53 | base of this visit | 7912 | 3028 | 756 | 2850 | 504 of 629 | 31 of 36 | not measured |
| 55 | 53 with `if (info && info->owner == this) continue;` and a second `if (info)` around the character test; no third arm of the loop head tests; 13 further `trace` calls removed (5 left) | 7916 | 2938 | 964 | 2729 | 449 of 604 | 25 of 36 | 255 / 250 |
| 56 | 55 with `if (info && isCharacter(this) && info->owner) { if (info->owner == getVehicle()) continue; }` | 7920 | 2943 | 996 | 2722 | 449 of 604 | 25 of 36 | 257 / 252 |
| 57 | 56 with 5 `trace` calls: the assignment to `maxTop`, the two range tests of the TestPoint arm, the front-hit `else` of `backHit` (`high < entry`), back hit `high < position.Z` | 7896 | 3028 | 805 | 2832 | 495 of 625 | 29 of 36 | 262 / 265 |
| 58 | 57 without the `trace` calls at `maxTop` and `maskBits`; `hasNoHigh(info) > 0` (a conditional expression) with `trace` in the arm; `trace` in the failing polygon TestSegment arm and behind `maxTop > minBottom` | 7888 | 2940 | 920 | 2772 | 491 of 607 | 32 | 258 / 258 |
| 59 | 58 with `hasNoHigh` as `if (...) return 1; return 0;`, and the last `trace` behind `minBottom < maxTop` instead | 7896 | 2966 | 884 | 2785 | 491 of 614 | 32 | 261 / 262 |
| 60 | 59 with `trace` back at `maskBits` and not at the polygon TestSegment | 7904 | 2972 | 889 | 2772 | 487 of 617 | 29 of 36 | 260 / 259 |

The last column counts right neighbours and the longest increasing run of simulated blocks, against the hand-checked retail order. In 58 and 59 two further pseudos were assigned to
retail slots by a doubtful alignment; they are not counted here.

### Retail's listing read first

- Loop head: `info` null, `info->owner` against `this`, `isCharacter(this)`, `info->owner` null, virtual call, compare. A null `info` goes straight to the filter test. One `if (info)` block and
  two separate tests of `info` both give this code.
- Behind the test of `info->high`, retail goes straight to the `moving` test. **The third arm (`else { trace }`) of 52 has no support in the listing.**
- Segment arm: two TestSegment calls in a row, the first result stored to sp+32, the second in sl; `frontHit`, then `backHit`; `useMesh`; `info->owner`; `isVehicle`. In the box arm `info->owner` is tested again,
  `frontHit` is tested again, and `backHit` is tested again behind a false `frontHit`. Our statements cover every value that is read, tested and stored there. Two calls with
  different argument blocks and results in different registers give no sign of a loop over two sides.
- Statements of 53 without support in the listing: all `trace` calls and the two unused `b2Vec2` locals.

### Findings

- **The second test of `info` as its own `if` removes a call estimate**: `info->owner == this` gets 15 percent instead of 30 and the code behind the filter tests is 1.18 times as frequent (block 40: 8322 instead of
  7053). Predicted, then confirmed by 55. The block graph is the same as in 52, so all block numbers of the model stay valid.
- With this head the demands of the last note change. The box code needs no factor of its own, and most `trace` calls lose their purpose. In the model on 52, scaled to this head, the natural loop
  head tests give 35 of 36 slots with only four local estimates (`maskBits`, second TestPoint, accept arm, assignment to `maxTop`).
- The model predicted 57 exactly in slots (29) and nearly in order (262 / 265). It was wrong for 56: the joined condition gets no flag, so the head keeps 0.993 of the frequency of 55, not 0.96. It was also
  wrong for 60 (35 slots predicted, 29 found): `minBottom` weighs 110 and the slot at 92 weighs 75 + 36, a miss by one.
- `else if (info->high == kNoHigh)` still needs 53 to 56 percent, or the `low` arm 44 to 47. This decides the slots 64/68 and 88/92 and no other tool gives both. `slopedIsTop` wins slot 64 only
  with this or with a rarer assignment to `maxTop`; the latter (57) moves its own block (53 in the model) away, so it is wrong.
- An `int` helper tested with `> 0` and a call in the arm gives 52.5 percent in the profile pass (59). It must return 1 and 0 by separate `return` statements; `? 1 : 0` is folded in front of the
  profile pass (58). After threading, the first block of the arm falls back to the 50 percent of the merged test, the blocks behind it keep 52.5. Both `hasNoHigh` and the call are inferred and steer the compiler only.
- The slot model gave a wrong weight for `circleRadius` when frequencies are scaled: its references are in blocks 194, 201 and 202, not 196. `build/r48m.py` corrects this.

### What is left

1. The estimate of the `info->high` test, as above. No natural source was found.
2. With 52.5 percent there, the code behind the filter tests has to be 0.965 to 0.972 times as frequent as in 55 (block 40 at about 8070 of 9900, or block 202 at 249 or less). The heads compiled so far give
   1.0 (55), 0.993 (56) and 0.95 (58 and 59, without the `trace` at `maskBits`). At 0.97 the model gives 35 of 36 slots.
3. The Z part of `slopedNormal` (184, here 192), unchanged.
4. Block order: 93; 200, 228 and 229; 110 to 119, 165, 174, 105, 220, 250 and 251; 262 against 263; 305, 125, 280, 263 and 240. Most lie behind the shape loop or in cold arms.

### Next step

Look for a natural filter that lets 81.5 percent of the shapes through to the category test, starting from 56, and simulate it on the dumps of 56 (same block numbers). Then take up the `info->high` estimate.
Do not compile 55 to 60 again. A form with a loop or a helper for the two sides has no support in the listing.

## Update 2026-12-26 (r46-w3): what each trace call supplies, attempts 53 and 54, parked (older)

Total attempts: 54. **The saved source is still attempt 52** (7920 bytes; retail has 7908). Two of six allowed attempts were used; for the rest no justified form was left. None matches.
`trace` is the empty late-inlined call; all its uses are inferred. Line numbers are those of the saved fragment, block numbers those of the `bbro` dump of attempt 52.

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Slots right |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 52 | saved form | 7920 | 3050 | 702 | 2879 | 524 of 637 | 32 of 36 |
| 53 | 52 without 12 `trace` calls (lines 420, 428, 440, 445, 468, 472, 486, 490, 538, 668, 673, 678) | 7912 | 3028 | 756 | 2850 | 504 of 629 | 31 of 36 |
| 54 | 53 with `maxTop = std::max(maxTop, top)` and `minBottom = std::min(minBottom, bottom)`, and without the third arm of the loop head tests | 7880 | 3014 | 756 | 2851 | 514 of 624 | 30 of 36 |

### What the trace calls supply

Each one gives its arm 29 percent instead of 50. The effect was tested one at a time in the block order and slot model, on the best model state found (below).

- **Lines 420, 428, 468, 472, 486, 490, 538, 668, 673 and 678 are not needed as a group.** In that state most change nothing, and attempt 53 confirms that all 12 removed calls together cost
  only 22 equal instructions and one slot, with 8 bytes less. The caps and range tests in the two height arms therefore give no evidence for a shared helper.
- **Lines 511, 564, 583, 603, 661 and 683 are supported** (back hit, the two inside tests, the accept test, the polygon test). Without one of them two to five slots or about ten blocks go wrong.
- Lines 414, 418 and 420 only matter together, and the model accepts several combinations. They cannot be separated by the block order.
- Line 849 (`ground > closest`): the model wants 50 percent there if +0x108e is to stand in its place, and 71 if the back-hit blocks are to be right. Unchanged from the last visit.

### Helpers tested in the model only

- **The whole shape test as one late-inlined function in which every `continue` is a `return`** (early return, 39 percent on each such edge, combined with the pointer estimate where there is one): 17 to 22
  of 36 slots, and a much worse order. Rejected, also with any single edge left out.
- **A late-inlined function for the two height tests at the loop head** (61 percent for `info->high == kNoHigh`): `minBottom` gets 109, still above the limit of 102. Rejected.
- **An `isMoving` or `isVehicle` helper**: 29, 50 or 71 percent on the filter, `moving` and mesh tests improves neither the slots nor the order.

### What retail needs, in the model

Four changes of frequency that no source form explains together give 35 of 36 slots and about 270 of 290 neighbouring blocks (now 32 and 252):

1. The arm `info->high == kNoHigh` at 0.76 to 0.81 of its value in 52 (54 to 57.5 percent). Equivalent: the `minBottom` assignment at 15 percent, or no third arm and 39 percent for the assignment to
   `maxTop` with 61 for the one to `minBottom`.
2. The box code (block 76 and everything it reaches) 4 to 8 percent more frequent. 61 percent for the second half of `frontHit || backHit` gives 7 percent, but no source was found for it. The 73 percent
   of an `int` tested with `> 0` gives 15 percent, which is too much.
3. The entry 2 percent less frequent than the shape loop now makes it.
4. Block 252 at 8 instead of 7, a tie.

`slopedNormal.Z` (184, here 192) follows if the accept arm (block 179) drops to 4 to 7 percent. That moves other slots away (the best state then has 34 of 36), so it is not a solution alone.

### Confirmed by the compiles

- The model predicts the result: 53 has the predicted slots and nearly the predicted order.
- `std::max`/`std::min` assignments give the same slot weights as the `if` statements (168, 170 and 91 for `slopedIsTop`, `maxTop` and `minBottom`), so the spelling is not the missing cause.

### Tools checked

The late-inlined empty call (used; it only gives 29, 50 or 71), a late-inlined function with early returns (rejected above), a comparison of an `int` (too strong), `std::max`/`std::min` (no effect on the
weights), the redundant test that is removed late (it only lowers blocks, points 2 and 3 need higher ones), and `__builtin_expect` (no established use here, so not used).

### Next step

Find the source of point 2. It is the only one that decides many blocks at once: 87, 93, 102, 109 and 146 all need it. Attempt 53 is a good base for that, since it has 12 inferred calls fewer: delete the listed
lines from the saved fragment. Do not compile 53 or 54 again.

## Update 2026-12-26 (r45-w2): loop tail, filter test and slot weights, attempts 50 to 52, parked (older)

Total attempts: 52. The saved source is attempt 52 (7920 bytes; retail has 7908). Three of six allowed attempts were used; for the rest no justified form was left. None matches.

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Slots right |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 49 | former saved form | 7912 | 3052 | 719 | 2854 | 500 of 637 | 24 of 36 |
| 50 | 49 with the plain loop tail `if (ground == 1.0f && closest == 1.0f && sloped == 1.0f) continue;`, the filter test as two nested `continue` statements with `trace` in front of the second (`maskBits == 0`), and without the `trace` behind `intersectLine` | 7916 | 2960 | 758 | 2793 | 501 of 614 | 30 of 36 |
| 51 | 50 with a complete copy of the `sloped` update in each polygon arm, and `slopedNormal` declared before `closestNormal` | 7948 | 2932 | 816 | 2742 | 473 of 612 | 26 of 36 |
| 52 | 50 with `trace` in a third arm (`else`) of the `info->low` / `info->high` tests at the loop head, and `trace` at the head of the `else` arm of `ground > closest`. Saved here. | 7920 | 3050 | 702 | 2879 | 524 of 637 | 32 of 36 |

Attempt 52 is two instructions behind 49 in "equal", and better in the last four columns. All `trace` calls are inferred, the three new ones too.

### Settled

- **The loop tail is the plain one.** This replaces the point "the loop tail tests `moving` before `ground`" of the next section. Retail's code at +0x15f8 to +0x1600 (branch, branch, reload of 1.0f,
  jump to +0x1116) and the default edge of the obstacle switch to the `ground == 1.0f` test at +0x1116 come only from the tail without `moving`. Its entry frequency is 44, not 43.
- **Entry frequency 44 needs the shape loop about 4 to 5 percent more frequent.** The model reaches this if the last filter test (`maskBits == 0`) has 29 instead of 50 percent.
  Predicted, then confirmed by 50: slots 96 to 104, 120/124 and 148/152 became right together. The `trace` that gives the estimate is inferred; only the estimate is supported.
- The polygon arms share one `sloped` update in the source. With two copies cross-jumping does not merge them (51).

### Still different

1. `minBottom` (88) against two pseudos at 80 and 84. Its weight must be between 96 and 102. It is 91 without the third arm at the loop head and 125 with it. The model has all
   three right if the arm `info->high == kNoHigh` has about 53 to 57 percent (71 now), or if the assignment to `minBottom` has 15 percent in 52. No source is known for either value.
2. The Z part of `slopedNormal` (184, here 192), and with it the exchange of the two normals (108 and 176 to 192). Unchanged: `closestNormal` has weight 21 and `slopedNormal` 13. The
   declaration order only selects which part shares the zero pseudo: with `slopedNormal` first it is the Z part of `slopedNormal`, in retail the X part of `closestNormal`.
3. The second arm of `ground > closest` (+0x108e). In the model it stands in its place if `ground > sloped` has 71 percent while `ground > closest` has 50, or if the `moving` test behind
   the loop has 48.8 percent. The first moves the back-hit blocks away, the second the blocks of the bounds code. With 71 percent for `ground > closest` (52) the back-hit blocks are right and this arm is not.
4. The blocks at +0xfd4, +0x125e, +0x1282, +0x13e4 and +0x1564, and small blocks behind +0x1b00.

A search over all single estimates and over 32742 pairs outside the shape loop on form 50 brought at most five further blocks into place.

### Next step

Find one source change that gives the loop head arm `info->high == kNoHigh` 53 to 57 percent. It should replace the `trace` in the third arm, which overshoots. Then point 3, starting from
the combinations named there. Do not compile the two-copy form again.

## Update 2026-12-26 (r44-w1): branch estimates and the loop tail, attempts 44 to 49, parked (older)

Total attempts: 49. The saved source was attempt 49 then (7912 bytes; retail has 7908). All six allowed attempts were used and none matches. Attempt 49 has the best
value in every column except the size, where 44 is exact.

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal | Slots right |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 43 | former saved form | 7888 | 2764 | 1174 | 2585 | 430 of 562 | 18 of 35 |
| 44 | 43 with `trace` in the failing arm of the polygon TestSegment, `trace` at the head of the front-hit `low > entry` arm, and one shared `sloped` update for the two front-hit cap arms | 7908 | 2908 | 1005 | 2724 | 468 of 597 | 19 of 36 |
| 45 | 44 with `trace` in front of 22 `continue` statements of the front-hit, back-hit, TestPoint and polygon arms; 8 other `trace` calls removed | 7912 | 2905 | 1025 | 2712 | 460 of 599 | 20 of 36 |
| 46 | 45 with the four height tests of the moving arm joined in one flag, `trace` behind it, `trace` in the arm of the second body test, `trace` back in the front-hit `else` of `backHit` (`high < entry`) | 7912 | 2945 | 939 | 2753 | 475 of 611 | 26 of 36 |
| 47 | 46 without `trace` at the four `sloped` continues of the polygon case; `ground` local to the not-moving arm, which returns by itself | 7896 | 3020 | 777 | 2834 | 499 of 629 | 24 of 36 |
| 48 | 47 with `if ((moving \|\| ground == 1.0f) && closest == 1.0f && sloped == 1.0f) continue;`; `trace` at the first of the two polygon `sloped` continues in each arm and at the head of the shared polygon update | 7904 | 3026 | 761 | 2840 | 499 of 629 | 24 of 36 |
| 49 | 48 with that last `trace` moved to the end of each arm, and one `trace` behind `intersectLine`. Saved here. | 7912 | 3052 | 719 | 2854 | 500 of 637 | 24 of 36 |

The columns are measured as in the sections below. "Slots right" compares the slots of the pseudos that could be assigned to a retail slot.

### Settled

These points come from the listing, the dumps and the comparison of compiled forms, not from a match. All `trace` calls are inferred. They leave no code, and
only the branch estimate that a call gives (29 to 71) is supported by retail.

- **`info->low` in r5 and the `std::max` pointer in sl** (point 4 of the last section). The allocator prefers `info->low` only if the block behind the polygon
  TestSegment has a frequency of about 30 to 39. It had 25. A failing arm that contains a call gives 34 to 36. Predicted, then confirmed by 44.
- **The two front-hit cap arms share one `sloped` update.** Retail has one copy at +0x1336 and the `low` arm jumps there (+0x1b08). Two source copies kept `fraction` in sl
  over the min/max code. The `goto` in the saved source is only one way to write it.
- **The capsule code needs no special vehicle condition.** The earlier search for 56 to 58 percent is obsolete. The body test itself is reached more often: 414 instead of 357. The four height
  tests give one flag, and the block behind `if (outside) continue;` contains a call. The capsule code then has 207, as the slot model asked. isIntersectingZ with separate returns and the
  double flag test of Persist were checked on paper and give 178 or less, so they were not compiled.
- **The loop tail tests `moving` before `ground`.** Retail's round limits in the block order need a function entry frequency of 43; the form of 39 to 46 gives 44, because three tests leave the
  loop on every path. In 47 the entry has 43, but the test of `closest` is copied (retail has it once, at +0x8c6). `moving || ground == 1.0f` gives both.
- **The shared polygon update stands behind retail's second `sloped` arm** (+0x14a8) if the second `continue` of each arm has 71 percent. A call at the head of the shared code does
  not give that estimate (48), because neither arm dominates it. A call at the end of each arm does (49).
- The `trace` behind `intersectLine` in 49 changed no estimate, since that arm already contains a call. It can be removed.

### Still different

1. `slopedIsTop` and `maxTop` (64 and 68), weights 161 and 163. In the model, `slopedIsTop` wins and `minBottom` also gets its slot 88 if the arm `info->low == kNoLow` at the loop head has about 46 to 47.5
   instead of 50 percent. No source is known for that.
2. Slots 88/92 (`minBottom` against `low`), 96 to 104, 120/124 and 148/152. The weights differ by one or two.
3. Slots 108 and 176 to 192. In retail the X part of `closestNormal` shares the zero pseudo and `slopedNormal` has the better slots; here it is the Y part and
   `closestNormal`. That needs a block +0xaa8 with a frequency below 20 (it has 87), or another weight for `slopedNormal`.
4. Block order: the second arm of `ground > closest` (+0x108e; retail has it directly behind the first), +0x13e4, +0x1564, the blocks at +0xfd4, +0x125e and +0x1282, and
   small blocks behind +0x1b00.
5. Reload rotation in the places that follow from these.

Checked with the block order simulator and not useful on 48: 29, 50 or 71 percent for each remaining test of the front-hit, back-hit and TestPoint arms one at a time, and 29 to 71
percent for the `moving` test behind the loop (+0x7b8). None brings more than about five further blocks into place, and those cost slots.

### Tools

`r42st.py`, `r43sim.py`, `r43fit.py` and `r43ord.py` of the earlier visits, an allocation model of the shape loop (push order from cost divided by conflicts plus one), and
single-edge and beam searches over the branch estimates. The search results are only hints: a combination counts only if a source form for it exists.

### Next step

Start with the second arm of `ground > closest`: the simulator puts it in its place only if the trace that starts at +0xff0 ends at +0xffc. Then points 1 and 3, which are local weights.
Do not search the vehicle condition again.

## Update 2026-12-26 (r43-w1): order of the arms and block order, attempts 38 to 43, parked (older)

Total attempts: 43. The saved source was attempt 43 then (7888 bytes). All six allowed attempts were used and none matches. It was chosen for its block
order and for the registers at the beginning, not for its totals: forms 38 and 41 have better totals.

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal |
| --- | --- | --- | --- | --- | --- | --- |
| 34 | former saved form | 7896 | 2878 | 1252 | 2478 | 335 of 598 |
| 38 | 34 with the segment arm in front of the TestPoint arm in the source, reached with `goto` | 7892 | 2886 | 1143 | 2565 | 365 of 603 |
| 39 | 38 without `goto`: `if (!TestPoint(p1) \|\| !TestPoint(p2)) {segment} else {trace; inside}`; loop tail `if (all three == 1.0f) continue; return false;` | 7884 | 2756 | 1304 | 2436 | 297 of 559 |
| 40 | 39 with a second unused `b2Vec2` in front of `xf`, and the sensor test nested | 7896 | 2766 | 1235 | 2597 | 463 of 576 |
| 41 | 40 with `trace` in the arm that accepts `closest > fraction` | 7896 | 2766 | 1226 | 2605 | 471 of 576 |
| 42 | 41 with the joined sensor test again; body test around the vehicle test, the vehicle arm ending in `continue`, `trace` behind it | 7888 | 2649 | 1516 | 2433 | 392 of 529 |
| 43 | 42 with the vehicle condition of 39. Saved then. | 7888 | 2764 | 1174 | 2585 | 430 of 562 |

The columns are measured as in the next section. A block that only stands in another place counts as different in all of them.

### Settled

These points come from the listing and the dumps, not from a match.

- **The segment arm stands before the TestPoint arm in the source.** This was the "extra reload" before +0x9bc. Reload hands out registers in source order, so
  the segment arm must start with the rotation that the `moving` test leaves. From 38 on the registers there are retail's.
- **The capsule arithmetic at +0x694 is no separate cause.** It was only the rotation; from 38 on it has retail's instructions and registers.
- **The joined TestPoint test gives retail's block order from +0xc1e.** The segment arm needs 71 percent and the TestPoint arm 29. In 39 and 43 the simulated order equals
  retail's from the `moving` test through the back-hit arm, the second TestPoint, the circle case and the first polygon blocks up to about +0x1130.
- **The loop tail `continue; return false;`** gives the outer loop the exit estimate that the slots of `inverse`, `radius`, `useHeightMap` and the loop constants need.
- **The segment block needs a frequency of about 414.** In 39 the threaded copy of the test merges with the block of the TestSegment calls, which then
  keeps 85. An unused local in front of `xf` keeps the two apart, and 40 to 43 have the right value.
- **The sensor test is joined** (`IsSensor() && info->owner`). The nested form of 40 and 41 shifts the reload registers at +0x54e and loses two
  instructions there. Its better slots come from scaling the whole loop body by 1.15, which happens to correct the capsule code too.
- **The arm that accepts `closest > fraction` is rare.** With 75 to 100 instead of 129, the slots 164, 168 and 172 are right.

### Slot model

The number of right slots was predicted before forms 41, 42 and 43 were compiled (28, 25 and 18 of 35) and came out so; for 40 it was 29 and came out as 26. For form 43 the model gives 32 of 35 with one more change:

- The capsule code behind the loop needs 201 to 208 and has 178, a factor of 1.13 to 1.17. The code of the other shape types then needs about 0.8 to 0.95 of
  its value, and the accepting arm about 100. 1.18 is already too much, so the 1.21 of form 42 cannot fit.
- That means a vehicle condition that is true in 56 to 58 percent of the cases. The joined test gives 50. An estimate of 57.5 percent (0.15 + 0.85 * 0.5) would fit
  both values, but no source is known that gives it with the null body leaving the loop.
- The body is tested a second time in retail (+0xdf6), so the `else if (shapes[i]->GetBody())` stays. Form 42 lost that block.

### Still different

1. The factor of the capsule code above. It accounts for the slots 92 to 152 in form 43.
2. `slopedIsTop` and `maxTop` (64 and 68). They weigh 162 and 163, so one reference more or less decides.
3. Reload rotation from the polygon case on. The first block with other registers is the TestSegment call at +0xf1c. The circle case (+0xe0e), the `++i` block (+0x50c) and the code
   behind the loop (+0x7b8) follow it in source order.
4. In the polygon case retail keeps `info->low` in r5 (+0xf44) and the pointer that `std::max` returns in sl. Here `info->low` is on the stack and the pointer is in r5. This is
   an allocation difference and probably the cause of point 3.
5. Block order behind about +0x1130: the blocks of the `sloped` tests and the late cap blocks.

### Next step

Start with point 4: find what makes `info->low` more important than the `std::max` pointer in the polygon case. It is a local cause and does not depend on the frequency of
the capsule code. Then look for a vehicle condition with 56 to 58 percent. Do not repeat nested body tests (35, 36, 37, 42).

## Update 2026-12-26 (r42-w2): from the top down, attempts 32 to 37, parked (older)

Total attempts: 37. The saved source was attempt 34 then (7896 bytes). All six allowed attempts were used. The forms were compared with retail from the
start of the function down, and each step kept the earlier ones only where the beginning agreed better.

| Attempt | Change | Size | Equal of 3369 | Different lines of 3410 | Fully equal | Stack operands equal |
| --- | --- | --- | --- | --- | --- | --- |
| 26 | former saved form | 7908 | 2835 | 1370 | 2392 | 270 of 588 |
| 32 | nested `continue` tests of form 30, on form 26; `Vector3 step; step = direction;`; `if (!frontHit && !backHit) continue;`; joined vehicle test in the mesh arm with a plain `else` for the box; no inner `if (backHit)` | 7904 | 2870 | 1266 | 2474 | 334 of 593 |
| 33 | 32 with new declaration order of the loop variables, nested `!frontHit` tests, nested mesh tests with `goto tested` | 7908 | 2791 | 1389 | 2394 | 307 of 579 |
| 34 | 33 with the joined mesh test of 32 again and `if (frontHit \|\| backHit) {...} else continue;`. Saved then. | 7896 | 2878 | 1252 | 2478 | 335 of 598 |
| 35 | 34 with the two height tests of the moving arm as one conditional expression, nested vehicle test ending in `continue`, no `trace` in the back-hit arm | 7908 | 2607 | 1805 | 2179 | 244 of 538 |
| 36 | 34 with `trace` in the rejecting arms of the height tests and of the segment test and at the start of the TestPoint arm, none in the back-hit arm | 7904 | 2791 | 1425 | 2374 | 270 of 581 |
| 37 | 34 with a nested body test around the joined vehicle test, the vehicle arm ending in `continue`, and `trace` behind it | 7896 | 2769 | 1492 | 2348 | 301 of 568 |

"Fully equal" counts aligned instructions with the same registers and stack offsets; branch targets and literal offsets are ignored. "Stack operands equal" counts, among the
aligned instructions whose retail form has an `sp` offset, those that are fully equal. "Equal" does not compare stack offsets.

### Confirmed by the listing

- **`Vector3 step; step = direction;`** reproduces the prologue at +0x80. There retail forms the address of `step` before it loads `direction.X`. With
  `Vector3 step = direction;` the load comes first.
- **Declaration order of the loop variables**: `obstacle`, `polygon`, `slopedPolygon`, `closest`, `sloped`, `maxTop`, `minBottom`, `slopedIsTop`,
  `slopedShape`. This gives retail's order of the initial stores at +0x480 to +0x4be and again at +0x1eb0. The slots of `slopedShape` (196) and
  `slopedPolygon` (200) are now retail's.
- **Nested `continue` tests at the loop head** keep retail's instructions from the start to about +0xa00, apart from slots, some reload registers and
  the vehicle capsule arithmetic.
- **`!frontHit`** compiles to an exclusive or with 1. Retail compares the two results directly, so the source tests them without negation.

### What still differs, from the top

1. Slots from the first instructions on. The first wrong pairs in retail's order are `slopedIsTop` and `maxTop` (64 and 68, frequencies 162 and 163 in
   form 34), then `minBottom`, `low` and the address of `reversed` (88, 92, 100).
2. The rotation of the reload registers. It parts at the start of the segment arm, +0x9bc: retail puts the address of `frontNormal` in r2 and `&segment` in r5, all
   these forms the other way round. All reloads of the TestPoint arm in front of it agree, so retail seems to have one more reload between the end of that arm and
   the first TestSegment call. The cause is unknown. The capsule arithmetic at +0x694 and the `++i` block at +0x50c follow from it.
3. Block order from +0xc1e. In retail the back-hit arm (+0xcc2) follows the front-hit arm directly, then come the second TestPoint test
   (+0xd5e), the circle case (+0xe0e) and the polygon case (+0xf1c). In form 34 the back-hit arm comes behind the circle case. Form 33 has the right place
   for the back-hit arm, because its box arm is more frequent, but the point address then falls from slot 84 to 112.

### Vehicle condition

The slots fit if the capsule code is about 1.2 times as frequent as in form 34. Three forms were tried. Form 35 makes the shape type switch too frequent, so the circle case
moves in front of the box arm. Form 36 raises the capsule code by 1.47, too much. Form 37 has about the wanted frequency, but the circle case
moves in front of the capsule code. So none of them is the source.

### Next step

A search over the simulated frequencies of form 30 found one fit that is better in both measures: order 247 and slot violation 4.75, against 211 and 24.25 for
the frequencies of form 32. It needs the box arm at 60 percent of the segment arm with the mesh code still near 50, no `trace` in the back-hit
arm, the box code of the TestPoint arm at 0.6 of its value, the capsule code at 1.2 and the type switch at 0.8. No source is known that gives the box
arm and the capsule code these values. The simulation predicted small gains for forms 36 and 37 that did not appear, so treat it as a hint only.

## Update 2026-12-26 (r40-w4): slot model, attempts 30 and 31, parked (older)

Total attempts: 31. **The saved source is still attempt 26.** Two of the six allowed attempts were used. The work stopped there because no remaining
form improves both the slots and the block order in the simulation.

### Stack slot model

The model reproduces all 140 spilled values and all 53 slots of forms 26 and 30, with no wrong slot:

1. The frequency of a spilled value is the sum over its references of `max(1, block frequency / 10)`.
2. The values are sorted by frequency, highest first; equal frequencies go by the lower register number. Each takes the first slot whose compressed live
   ranges do not conflict.
3. The slots are sorted by the summed frequency of their values. Slot `k` lies at `24 + 4 * k`, minus 4 for each earlier slot whose value lives in
   the incoming argument area (`hitPoint`, `freePoint`, `hitShape`, `hitNormal`).

### What the retail slots need

Retail's slot order was turned into inequalities between block frequencies (block numbers of the 192r.dce dump of form 26). These are fits, not proofs:

| Code | Form 26 | Retail needs about |
| --- | --- | --- |
| Everything behind the three `continue` tests at the loop head | 1411 | 2010 (factor 1.43 to 1.51) |
| Vehicle capsule block 203 | 125 | 200 or more, so another factor 1.12 to 1.22 |
| Mesh blocks 101 and 103 | 52 and 44 | 110 to 180, near half of the segment arm |
| Box height selection 111 | 247 | 130 to 180 |
| Accept arm of the `closest` test 180 | | at most 50 to 60 |
| Back-hit body 160 and the code behind the TestPoint tests 73 | | twice form 26 |
| Entry block against outer loop | 20 | 30 to 49 |

The factor 1.43 has a natural source. The first `continue` test contains calls, so as one `||` expression it becomes a bool that is predicted at 50
percent. As fully nested `if` statements each test is a direct branch and 7053 of 9900 survive instead of 4950. The other rows have no source that
the dumps justify, apart from inferred `trace` calls.

### Attempts

| Attempt | Change from attempt 26 | Size | Equal of 3369 | Different lines | Stack operands equal |
| --- | --- | --- | --- | --- | --- |
| 26 | base | 7908 | 2835 | 1370 | 291 of 588 |
| 30 | first `continue` test as nested `if` statements; joined `if (TestPoint(p1) && TestPoint(p2))`; redundant inner `if (backHit)` removed; `trace` in the accept arm of `closest > fraction`, behind the polygon `TestSegment` test and in the `else` of `info->low == kNoLow` | 7900 | 2752 | 1461 | 357 of 558 |
| 31 | as 30, without the nested `continue` test and without the two polygon `trace` calls | 7968 | 2395 | 3102 | 34 of 507 |

"Stack operands equal" counts, among the aligned instructions with an `sp` operand, those with the same operand.

- Attempt 30 confirms the slot half of the model: the slot violation falls from 53 to 38 and more stack operands agree. The block order gets worse
  (score 221 of 303, form 26 has 234 of 305). The model had promised 248, so its prediction of the order across a source change is not reliable. It is
  exact only on the dumps of the form itself.
- Attempt 31 was predicted from the dumps of form 26 as slightly better in both (order 242, slot violation 50). It is much worse, because the
  allocation changes: 107 values live in memory instead of 94, `count` gets r11 and `low` is spilled. The simulation of form 26 keeps the set of spilled
  values fixed and cannot see this. Attempt 27, also with the joined test and without the nested `continue` test, lost ground in the same way (2402
  equal). Attempt 30 has the joined test together with the nested one and keeps the allocation of form 26.

On the dumps of attempt 30, three 500-step random searches over the branch probabilities reached at best order 246 with slot violation 18. That needs
six changes at once with no known source, among them the `owner` test in front of `isVehicle` at 85 percent (now 70), the entry test of the loop over
`body->shapeList` at 61 percent (now 91), the second TestPoint test at 15 percent (now 29) and the `useMesh` test at 71 percent (now 50).

Combinations of up to four simpler levers (polygon `trace` calls removed, accept `trace` removed, `owner` at 85 percent, `isVehicle` at 61, 71 or 85
percent, `frontHit` at 29 percent) stay between order 221 and 223 at best. Attempt 30 without the two polygon `trace` calls simulates at order 223 and
slot violation 37. It was not compiled, because its order is still below that of form 26.

### Next step

Start from attempt 30 without the polygon `trace` calls. The `owner` test is at 70 percent and not 85 because the block behind it contains the call of
`isVehicle`; a form in which that call stands in a later block would give 85. Any new form should keep the nested `continue` test if the TestPoint
tests are joined. A model of which values are spilled is missing.

## Update 2026-12-26 (r38-w3): attempts 27 to 29, parked

Total attempts: 29. **The saved source is still attempt 26**, which was rebuilt unchanged with dumps first (7908 bytes, 2835 of 3369 aligned
instructions equal, 1370 different lines in the listing comparison). Three of the six allowed attempts were used. None of the three new forms is better, and
the remaining ideas have no source that the dumps justify.

Block numbers are those of the 192r.dce dump of form 26: 71/72 the two TestPoint tests, 73-95 the code behind them, 96-110 the segment and mesh
arm, 111 the test of `frontHit`, 112-157 the front-hit arm, 158-178 the back-hit arm, 179-181 the `closest` test, 207-234 the polygon case.

| Attempt | Change from attempt 26 | Size | Equal of 3369 | Different lines |
| --- | --- | --- | --- | --- |
| 27 | joined `if (TestPoint(p1) && TestPoint(p2)) { trace; ... } else { ... }`, `trace` in the null-owner arm behind it, after `if (high < exit) continue;` in the front-hit arm and in the last `else` of `backHit`; redundant inner `if (backHit)` and both calls of the back-hit arm removed | 7948 | 2402 | 2842 |
| 28 | redundant inner `if (backHit)` removed (its `trace` kept), `trace` in the accept arm of `closest > fraction` | 7888 | 2833 | 1360 |
| 29 | `trace` behind the polygon `TestSegment` test, in the `else` of `info->low == kNoLow`, and in the accept arm of `closest > fraction` | 7896 | 2833 | 1389 |

`trace` is the empty late-inlined call `trace(RayTrace<int>::event)`; every use of it is inferred.

What was found:

- The case order at +0xe06 is not a separate cause. Retail and attempt 26 both test type 0 and then type 1; only the distance to the polygon block
  differs, because the small block at +0xeb8 lies in front of it.
- The bbro simulator reproduces the order of attempt 26 (a difference only in the tail). A search over the branch estimates compared the simulated order
  with retail's (305 pairs at most). Attempt 26 has 236. With free block frequencies the best result was 277. It needs the blocks behind the two
  TestPoint tests at about twice their frequency (119 to 142 instead of 59), the back-hit arm at about twice its frequency (36 instead of 18), and both null-owner
  blocks (75 and 110) at about 50.
- A joined TestPoint condition gives the frequency 119, but it is wrong: attempt 27 shows that the later arm blocks fall to 83 percent, the order
  gets worse, and stack slots and registers change through the whole function. Keep the nested tests.
- A back-hit arm of 36 changes the register choice for `step.Z` and the exit height again (attempts 25 and 28). The note of attempt 26 allows 10 to 29 or 40 to 49.
  39 percent of 123 would be 48, but no source with that estimate is known at this place.
- Attempt 29 reached the calculated frequencies (209: 10, 180: 63), and the simulated score rose from 236 to 249. The real code did not gain an equal
  instruction. The simulated order score alone is therefore not a sufficient reason for a compile.
- An `int` that holds the TestPoint result and is tested with `> 0` (73 percent) was only calculated: 212 for the first test and 233 for the second, both
  lower than 236. It was not compiled.
- Stack slots: the frequency of a spilled value is the sum of its references times the block frequency divided by 10. This reproduces nearly all slots of attempt 26.
  Compared with retail, six neighbouring pairs of values are in the wrong order there: `slopedIsTop` (117) and `maxTop` (118), `maxTop` and the
  address of `segment` (122), `segment` and the address of `normal` (136), the address at sfp-140 (46) and `minBottom` (65), `minBottom` and `low` (77), and
  `slopedNormal.X` (15) and `closestNormal.Z` (22). A lower box arm (111 at about 175 instead of 247) and a lower accept arm (180 at 18 instead of
  109) remove most of them in the calculation. The assignment of retail's slots to these values was inferred from the aligned instructions.

Next: find a source in which the code behind the nested TestPoint tests has about 119 while the first block of the segment arm stays at 350, and in which the
back-hit arm has 40 to 49. Check slots and order together before the next compile.

## Update 2026-12-26 (r37-w7): attempts 24 to 26, parked

Total attempts: 26. **The saved source is now attempt 26** (7908 bytes, the size of retail). Attempt 23 was rebuilt unchanged with dumps first (7944 bytes).

"Lines" counts the listing lines that differ after alignment, registers and stack offsets included. "Equal" counts aligned instructions with registers, stack offsets and literals ignored, of
3369 in retail. Both scripts are new in this round, so compare the numbers only within this table.

| Form | Bytes | Lines | Equal | Change |
| --- | ---: | ---: | ---: | --- |
| 23 | 7944 | 1503 | 2767 | Base. |
| 24 | 7948 | 1468 | 2778 | No `nearest` copy: the final test is `if (closest > fraction) { closest = fraction; ... }`, and the arms no longer assign `closest`. |
| 25 | 7888 | 1360 | 2833 | Form 24 with empty late calls at the start of the back-hit arm and in front of the two tests of `position.Z + step.Z` that stand in the `else` of `backHit`. |
| 26 | 7908 | 1370 | 2835 | Form 25 with a second, redundant `if (backHit)` around the back-hit arm. Saved here. |

What is settled now (from dumps and the comparison, not from a match):

- **Direction of the closest test.** Form 24 gives retail's compare direction and structure at +0xa9a and nearly all of +0xb00 to +0xbff. The open question of the last section is answered: no copy.
- **Back-hit code, +0xcc2 to +0xd5d.** In form 26 it has retail's instructions, registers and block order, with other numbers for spill slots. The three copies of the `IntersectRayCapping`
  arguments that retail merges at +0xd36 are merged as well. Two pseudos compete for sl here: `step.Z` and the exit height. The allocator spills the one with the lower priority first (memory cost
  divided by the conflicts that are left), and in a tie the one with the lower cost. With the block at 62 of 10000 the exit height wins sl, at 36 (form 25) too. The calculation gave the tie, and so
  retail's choice, for 10 to 29 and for 40 to 49. Form 26 has 18 and confirms it. The merge of the argument blocks follows, because reload then picks the same registers in each copy.

What is left:

- Numbers of many spill slots, already from the prologue on. They follow from use frequencies, so they depend on the remaining estimates.
- The tests at +0x138c should have a higher frequency than the test at +0x13e2, which has about 13 to 15 in retail's order. This fits a back-hit block of 40 to 49 better than one of 18.
  That needs 33 to 40 percent for `backHit` where the hit block has 123. No spelling is known: 39 percent needs a call and an early return, and the arm is inside the loop.
- The blocks for `step.Z <= 0` (+0xeb8), for a missing owner (+0xfd4, +0xfde) and the case order at +0xe06 are as in the last section.
- A beam search over the estimates of all branches of form 25, with the block order simulator, reached 124 of 143 retail neighbours (118 without a change). It needed four changes at once that no known
  source gives, so it is not a justified form.

Tools checked: the late inlined call and the redundant test (both used), a named `bool` condition (the arms test single hit flags), an early return in a late helper (needs the arm itself in the helper, and the arm has
`continue` and changes six locals).

Next: rebuild form 26 and look at the order of the spill slots, now that the structure up to +0xd5d agrees. Do not compile the forms in the tables again.

## Update 2026-12-26 (r36-w7): attempts 19 to 23, parked

Total attempts: 23. **The saved source is now attempt 23** (7944 bytes, 5611 differing bytes). The older sections below describe attempt 14 and earlier. `LevelObjectTestRayForm16.patch`
applied to attempt 14 and was removed; it is in the history of this folder. Attempt 14 was rebuilt unchanged with dumps first (7912 / 5359, as noted).

"Lines" counts the listing lines that differ after alignment, registers and stack offsets included. "Equal" counts aligned instructions with registers and stack offsets ignored.
The count of differing bytes is positional and does not show the progress.

| Form | Bytes | Differing bytes | Lines | Equal of 3374 | Change |
| --- | ---: | ---: | ---: | ---: | --- |
| 14 | 7912 | 5359 | 2694 | 2658 | Base. |
| 19 | 7944 | 5635 | 2165 | 2610 | Form 15 with an empty late call at the start of the front-hit arm (`frontHit` 29 percent, the "next form" of round 34). |
| 20 | 7940 | 5668 | 2205 | 2618 | Form 15 with empty late calls in the arm that rejects the shape and in the `else` of `high < entry`. |
| 21 | 7940 | 5658 | 2102 | 2647 | Form 20 with `backNormal` declared beside `frontNormal`. An unused `b2Vec2` keeps the block split at the start of the arm. |
| 22 | 7944 | 5636 | 1962 | 2714 | Form 21 with empty late calls in the two arms that calculate `fraction` in the TestPoint code and in the `else` of `high < exit`. |
| 23 | 7944 | 5611 | 1806 | 2761 | Form 22 with `if (!moving) {...} else {...}` and a `switch` on the shape type, polygon case first. Saved here. |

The empty late call is `trace(RayTrace<int>::event)`: an empty function declared `extern template` and called through a function pointer parameter. GCC counts it as a call when it
estimates the branches and inlines it afterwards. It leaves no code. It is inferred from the estimates only and is probably not the original spelling.

What is settled now:

- **`frontHit` is not at 29 percent.** Retail falls through from the test at +0xc1a into the front-hit arm at +0xc20, so the arm is at 50 percent or more. The conclusion of rounds 33 to 35 was wrong.
  The back-hit block comes before the second TestPoint call because the box code is heavier (247 instead of 217). The estimate of 71 percent for the second hit test gives that. From
  +0x9ba to +0xd5e form 20 has retail's block order.
- **Frame.** Retail keeps `margin`, both `otherNormal`, both `destination`, `point` and `offset` in one 12-byte slot (sp+0x35c), and `line`, both `other` and `circle` in one 24-byte slot (sp+0x274).
  `backNormal` has a slot of its own (sp+0x3c8). GCC shares slots only between scopes that do not overlap, and a partition takes over the conflicts of all its members. With `backNormal` in the
  arm it joined the 8-byte group, `point` could not, and `line` got a separate slot. Declared beside `frontNormal` it gives the retail frame size and the retail addresses of the locals (21).
- **Order of the arms.** Retail keeps the addresses sp+0x274, sp+0x3e0 and sp+0x35c in stack slots during the shape loop. The loop invariant pass takes invariants of equal cost in the order in which it
  visits the blocks, and later blocks come first. These three are the first ones of the circle case. So the `moving` arm comes after the TestPoint arm in the source, and the circle case after
  the polygon case. A `switch` also explains the single load of the type with the tests for 0 and then 1 (+0xe06, +0xf12). Form 23 confirms it: from +0xb00 to +0xbff 19 lines differ instead of 93.

What is left:

- Up to +0x676 only the numbers of spill slots, a few registers and the direction of some comparisons differ. Retail compares `maxTop` with `top` and `nearest` with `closest` in this order, ours the other way
  round. GCC puts the SSA name with the lower version first. PHI results get their versions before ordinary definitions, so `nearest`, an ordinary copy, comes second in ours. Retail should compare the
  loop value itself. Attempt 7 (a separate variable for the hit) loses the shared register, so another spelling is needed.
- In form 23 the argument blocks of `IntersectRayCapping` are merged into one block before the reordering, which moves the tests at +0x138c in front of the second TestPoint call. A search over the estimates
  that an empty call can give found no order closer to retail on this graph.
- Retail places the block for `step.Z <= 0` (+0xeb8) before the polygon case (+0xf06), and the two blocks for a missing owner (+0xfd4, +0xfde) before the code after the loop. This needs a higher frequency of the TestPoint
  code than 59 behind the second call. No source is known.

Tools checked: the late inlined call (used), a redundant test that is removed late (it only lowers blocks, and the open points need a higher frequency), a named `bool` condition (the hit test and the TestPoint tests
have no joined condition in retail).

Next: find a spelling in which the closest test reads the loop value of `closest` without a copy, then look at the merged argument blocks. Do not compile the forms in the tables again.

## Update 2026-12-25 (r35-w8): attempt 18, parked

Total attempts: 18. The saved source is still attempt 14, which was rebuilt unchanged with dumps (7912 / 5359, as noted). "Equal" counts instructions that agree in order with registers included;
it is another script again, so compare it only within this table.

| Form | Bytes | Differing bytes | Equal of 3410 | Change |
| --- | ---: | ---: | ---: | --- |
| 14 | 7912 | 5359 | 2075 | Base. |
| 18 | 8044 | 5673 | 2101 | Form 15 with the whole front-hit arm in an inferred file-static function `clipFrontHit` that returns false where the arm has `continue`. |

The idea was the "next form" below: a helper that is inlined after the branch estimates, so that `frontHit` gets the 29 percent of a call. It does not work here. A static function with one caller is inlined
before the estimates when its body is below `max-inline-insns-auto`, and this arm is below it. Only a larger one is left for the later inliner (seen in `Character::pollForCover`, form 23, where the `einline2` dump says
"limit reached"). `frontHit` keeps 50 percent: box code 217, front-hit block 108, back-hit block 54 after its test.

A larger helper would have to contain both arms. Then the call stands in front of the test of `frontHit` and gives it no estimate, and the box code itself would get the 29 percent, which is the wrong direction.
So no helper gives `frontHit` 29 percent, and the estimate has to come from something else.

Next: the frequencies that retail needs are unchanged (front-hit block 50 to 60, back-hit block more than 119). Look for another source of a low `frontHit` that does not depend on a call.

## Update 2026-12-25 (r34-w2): attempt 17, parked

Total attempts: 17. The saved source is still attempt 14. Forms 14 and 16 were rebuilt unchanged with dumps (7912 / 5359 and 7928 / 5613, as noted). "Equal" counts the instructions that agree in
order with registers, stack offsets, literals and branch targets ignored; it is a new script, so compare it only within this table.

| Form | Bytes | Differing bytes | Equal of 3410 | Change |
| --- | ---: | ---: | ---: | --- |
| 14 | 7912 | 5359 | 2806 | Base. |
| 16 | 7928 | 5613 | 2822 | See below. |
| 17 | 7948 | 5583 | 2769 | Form 15 with two inferred inline helpers: `toVector3(frontNormal)` for the two normals, and `getRayPoint(position, step, fraction)` for the six entry and exit points. |

Attempt 17 is the "next form" of the section below: a helper at the start of the front-hit arm, so that `frontHit` gets the 29 percent call estimate. It does not work, because `getRayPoint` is small enough
to be inlined before the profile pass even with six callers. `frontHit` keeps 50 percent (108 of 217). A helper must be clearly larger than that to be inlined late.

- Up to about +0x1080 forms 14 to 17 have nearly all of retail's instructions in retail's order. The differences are in the small blocks of the box test (+0x1080 to +0x1632), where the block order is wrong, and in the registers.
- The block order simulator reproduces form 17 except for two exit blocks, so it can be used here to test frequencies before a compile.
- Tools checked: static that is never written (it lowers all blocks behind it in the same way, so it cannot raise the back-hit block above the second TestPoint block), a joined test in a helper with
  separate returns (the box code would get the 175 of the first incoming edge instead of 262, which is the wrong direction), and late inlining (above).

Next: simulate `frontHit` at 29 percent on the dump of form 17 and compare the simulated order with retail block by block. Only if that agrees, look for a larger helper, for example one that also
contains the test against `low` and `high`.

## Update 2026-12-25 (r33-w6): attempt 16, parked

Total attempts: 16. The saved source is still attempt 14, which was rebuilt unchanged with dumps (7912 bytes, 5359 differing). `LevelObjectTestRayForm16.patch` changes it
to attempt 16. The numbers come from a fourth script (registers, stack offsets, literals and branch targets ignored), so they compare only with each other.

| Form | Bytes | Differing bytes | Ratio | Any order | Change |
| --- | ---: | ---: | ---: | ---: | --- |
| 14 | 7912 | 5359 | 0.804 | 2465 of 3374 | Base. |
| 16 | 7928 | 5613 | 0.811 | 2484 of 3374 | Form 15 (nested vehicle tests, `goto` behind the mesh code) with `const int backHit` and `if (frontHit \|\| backHit > 0)`. |

Attempt 16 confirms the condition that attempts 13 to 15 worked towards: the back-hit block now has 125, more than the 119 of the second TestPoint block, and
comes before it, as in retail (+0xcc2 before +0xd5e). The spelling is not the original: GCC tests the int with `cmp r1, #1`, and retail has `cmp r1, #0` at +0xa0a.
So the hit test is 50/50 twice in retail, and the box code gets its frequency in another way.

What the retail order says about the frequencies (calculated from the reordering rules, not compiled):

- The `low > entry` block (+0x118c) comes after the X bounds code (+0x115c, 25), and in form 16 it has 62 and comes too early. It is half of the front-hit block.
- So the front-hit block should have about 50 to 60 and the back-hit block more than 119. That fits when `frontHit` is estimated at 29 percent
  and the box code has 170 or a little more. 29 percent is the call estimate: the front-hit arm would begin with a call that is inlined later.
- Form 15 has 217 for the box code. With 29 percent for `frontHit` that would give 63 and 154, which also fits. This is the next form to try, when a
  natural helper at the start of the front-hit arm is found. The vector operators are inlined before the estimate and do not count.
- The two blocks for a missing owner (+0xfd4 and +0xfde) come before the code after the loop (50) in retail. Ours have 18 and 75. This is not explained.

The call targets were compared with retail as well. Apart from the `fcmpeq` and `fdiv` calls that retail merges (see "Tail merging"), all targets agree.

## Update 2026-12-25 (r31-w5): attempt 15, parked

Total attempts: 15. The saved source is still attempt 14, which was rebuilt unchanged (7912 bytes, not counted). The numbers come from a third
script that compares the instruction names only, so they cannot be compared with the tables below.

| Form | Bytes | Differing bytes | Ratio | Any order | Change |
| --- | ---: | ---: | ---: | ---: | --- |
| 14 | 7912 | 5359 | 0.842 | 2782 of 3374 | Base. |
| 15 | 7920 | 5044 | 0.828 | 2788 of 3374 | `useMesh && info->owner && isVehicle(...)` as three nested `if` statements, with a `goto` to the closest test behind the mesh code. |

Form 15 raises the box code from about 131 to 217 of 10000 and the back-hit block from 66 to 109. Retail's order needs the back-hit block above the second
TestPoint block, which has 119. So the direction is right, but the change is too small and the block order does not improve.

What the frequencies say now: the hit test leaves 262 of 350 (`frontHit || backHit` with two times 50 percent), and the mesh code takes 46 of these. The box code
needs about 240, so the mesh code may take at most 9 percent instead of 17.5, or `frontHit` must be predicted at less than 45 percent.
Falling back to the box code when the vehicle has no collision mesh would add only 7.

## Update 2026-12-25 (r30-w7): attempts 13 and 14, parked

Total attempts: 14. The saved source is now attempt 14: 7912 bytes against 7908.

"Any order" counts the instructions in runs of 10 or more that are equal to retail at any position, with registers, stack offsets and branch
targets ignored. The ratios here come from another script than those of the next section, so form 11 was measured again (rebuilt unchanged, not
counted).

| Form | Bytes | Ratio with registers | Ratio without registers | Change |
| --- | ---: | ---: | ---: | --- |
| 11 | 7896 | 0.614 | 0.751 | Base. |
| 13 | 7904 | 0.603 | 0.762 | In the segment test arm: `const b2XForm& xf = shapes[i]->GetBody()->xf;` and then the declaration of `backNormal`. |
| 14 | 7912 | 0.606 | 0.802 | Form 13 with the two TestPoint tests as nested `if` statements and a `goto` to the closest test. Any order: 2480 of 3410. Saved here. |

This confirms the first cause named in the next section ("what is left"). The arm needs a first block without a call that keeps a live statement:

- `b2Vec2() {}` leaves a label, which ends the block. With `xf` loaded before it the first block stays, and the call heuristic does not see the
  TestSegment call. In form 9 nothing stood before the label, so that block was removed.
- `if (a() && b())` goes through a temporary bool. With nested tests the first TestPoint gets 29 percent and the second 50 percent, and the arm
  keeps its 350 of 10000 after jump threading. The order from the shape loop to retail offset +0xcc0 is then retail's, the mesh hit included.
- The `goto` is a means to get the direct branches. The original spelling is not known.

What is left in the block order: retail places the back-hit code (+0xcc2) and the shared IntersectRayCapping call directly after the front-hit code of the
box test and before the second TestPoint call (+0xd5e). Ours has the second TestPoint call first. In the dump the back-hit block has 66 and the second
TestPoint block 119, so the back-hit block needs more than 119, or the other less than 66. After that come the smaller blocks of the box
test. The registers were not looked at.

Next: find why the box code has a higher frequency in retail (`frontHit || backHit` takes 25 percent off, `useMesh && owner && isVehicle` another 50).

## Update 2026-12-25 (r29-w3): attempts 7 to 12, parked

Total attempts: 12. The saved source was then attempt 11: 7896 bytes against 7908. The sections "Comparison of the
saved form (form 4)" and "What is still different" below describe form 4. The frame, the vertex lookup and most
code after the shape loop are now settled.

"Equal" counts equal instructions in an aligned listing diff, with registers and offsets included. "Ratio" is the
difflib ratio with registers, stack offsets and branch targets ignored. Retail has 3410 listing lines.

| Form | Bytes | Equal | Ratio | Change |
| --- | ---: | ---: | ---: | --- |
| 4 | 7972 | 1045 | 0.651 | Rebuilt unchanged as the base (not counted). |
| 7 | 8136 | 1142 | 0.639 | Each hit path loads `fraction` into a separate local `hit`. |
| 8 | 7920 | 1873 | 0.756 | Each hit path loads `fraction` into `closest` itself; the old value is in `nearest`. |
| 9 | 7924 | 1803 | 0.746 | Form 8 with `backNormal` declared in the segment test arm. |
| 10 | 7938 | 1653 | 0.697 | Form 8 with nested TestPoint tests, a `goto` to the closest test and a `Vector3` at the head of the arm. |
| 11 | 7896 | 1920 | 0.757 | Form 8 with the vertex index selected, not the vertex. |
| 12 | 7880 | 1603 | 0.672 | Form 11 with an inline `getHeightRange(info, low, high)` for the three low/high selections. |

Causes confirmed by these forms:

- **Frame and loop registers.** Retail loads `fraction` for the closest test in the predecessor blocks. That value
  and the next value of `closest` share one register (r5) and are live while `info` (r4) is used. The next value of
  `sloped` then takes sl, `count` goes to the stack, and `shape` can be reloaded from memory. In form 4 the test has one shared load, `count`
  takes fp and the frame is 8 bytes larger. Form 8 gives the retail loop latch and the retail frame size.
  The two values share a register only if they belong to one source variable, which is why form 7 does not work. The
  spelling with `nearest` is a guess; the original source may reach the same effect in another way.
- **Vertex lookup.** `vertices[(flags & 0x80) ? edge : (edge + 1) % count]` gives the retail code: the index is
  scaled before the bit 7 branch and the base is added after the join. A run of 358 instructions from +0x170a is
  equal with registers ignored.

What is left is mostly the block order in the shape loop, which the estimates decide:

- The merged `TestPoint && TestPoint` condition gives the segment test arm only 29 percent, because GCC predicts a
  successor block that contains a call as unlikely. Jump threading later corrects the frequency of the first
  block of the arm (350) but not of the blocks after it.
- A simulation of the block reordering pass gives nearly the retail order when those later blocks get the matching
  frequency (first TestPoint 29 percent true, second 50 percent, with direct branches). It does not place the mesh hit block
  (0x2a06f8) before the null owner block (0x2a07f0), as retail does.
- Refuted ways to get there: an empty constructor at the head of the arm leaves the call in the first block (form
  9). A `Vector3` whose stores are dead is removed before the profile pass, so both arms get 50 percent (form 10).
  The helper of form 12 changes the estimate of `moving` to 50 percent and makes the order worse.

Next (done in attempts 13 and 14): find source in which the first block of the segment test arm has no call at the profile pass but keeps a live
statement, then compare the block order again. The comparisons `fraction < sloped` in the two sloped paths should
also be checked, since retail calls `fcmplt(fraction, sloped)`.

The first hunk of the view changes below only edits a comment and no longer applies to today's `LevelObject.cpp`.
The other hunks apply with offsets.

## Comparison of the saved form (form 4)

| Measurement | Ours | Retail |
| --- | ---: | ---: |
| Symbol bytes | 7972 | 7908 |
| Frame bytes below the pushed registers | 1012 | 1004 |
| Runtime and direct calls plus virtual calls | 459 | 455 |

The measure mode reports 7423 differing bytes, 5746 of them outside relocation fields, the first
at +0x14. Those counts are positional, so one shifted block accounts for most of them. When the
function is split into blocks at branches and labels, 25% of the retail instructions are in a block
that is identical in ours when registers and stack offsets are ignored, and 17% when only stack
offsets are ignored. If a block only has to agree in length, calls and compares, it is 49%.

The prologue through 0x2a068a and the edge avoidance code (0x2a123c to 0x2a1664 and 0x2a184c to the
end) have the retail structure, apart from register choice, 8-byte frame shifts and the points below.

## What is still different

1. **Frame.** Ours has 8 more bytes of spill area (57 stack words used below the named locals against 55). The named locals
   have the same order and, apart from that shift, the same offsets as in
   retail. The register allocation differs from the start, so this should be settled first.
2. **Block order in the shape loop.** After the two TestSegment calls retail places: the mesh code
   (0x2a062c), the closest test (0x2a068c), the range test for a downward step (0x2a06c4), the mesh
   hit (0x2a06f8), the non-mesh box code (0x2a07f6), the back-hit code (0x2a08b6), the shared
   IntersectRayCapping call (0x2a092a), the TestPoint and inside code (0x2a0952), the circle
   (0x2a09ea), the polygon (0x2a0b06) and the cold blocks. Ours has the second TestPoint call and
   the inside code directly after the closest test and its update, and the range test, the mesh hit
   and the non-mesh code later.
3. **Tail merging.** Ours has 29 `fdiv` and 55 `fsub` calls against 26 and 54, and 21 virtual calls
   against 20. The totals follow from the block order: retail merges more identical ends.
4. **`maxTop < top` and `minBottom > bottom`.** Retail calls `fcmplt(maxTop, top)`. GCC orders two
   SSA names by version, and versions are recycled, so this flips between forms without a related
   source change. It was right in form 1 and wrong in forms 2 and 3.
5. **Vertex lookup.** At 0x2a13a2 retail loads the body, computes `shape + 88`, shifts `edge` by 3
   before the bit 7 branch, keeps the `(edge + 1) % vertexCount` arm inline and adds the base after
   the join. Ours places the modulo arm out of line and adds the base in both arms.

## Attempts 1 to 6

The three ratios are difflib ratios of the instruction list against retail: with stack offsets
ignored, with registers and stack offsets ignored, and over calls, compares and branches only.

| Form | Bytes | Fixed-byte differences | Ratios | Change |
| --- | ---: | ---: | --- | --- |
| 1 | 7932 | 5804 | 0.381 / not kept / 0.542 | First complete body. |
| 2 | 8000 | 5576 | 0.462 / not kept / 0.626 | Box2D operators that store members through `Set`, loop on `GetVertexCount()`, cross product with named terms. |
| 3 | 7980 | 5588 | 0.399 / 0.638 / 0.631 | `TestSegment` returns `bool`, `firstVertex` member, `if (type == 1) ... else if (type == 3)`. |
| 4 | 7972 | 5746 | 0.472 / 0.660 / 0.633 | `if (frontHit \|\| backHit) {} else continue;`, `switch` on the obstacle type, `!=` and `\|\|` in the final test, `found` declared before the bit 8 test. Saved here. |
| 5 | 7972 | 5773 | 0.469 / 0.644 / 0.560 | The mesh branch leaves with `goto` to the closest test. Same blocks as form 4 in another order, and a worse order. |
| 6 | 7964 | 5760 | 0.467 / 0.657 / 0.633 | Form 4 with `xf` and `vertices` locals after the 0x40 block. The modulo arms stay out of line. |

Four generic snippets with only `b2Vec2` `operator+` and `operator*` variants were also compiled to
learn their evaluation order. They do not resemble this function and are not in the count.

## Findings about GCC 4.4.0

- `b2Vec2 v; v.Set(...); return v;` evaluates both sums before both products, as retail does. An
  operator that returns a constructed value interleaves them.
- An explicit constructor call ends a basic block, so its arguments are complete before the stores
  that follow.
- `!a && !b` on `int` becomes `(b | a) == 0`; on `bool` it becomes two exclusive-or tests.
- `&shape->vertices[0] + edge` is folded into an indexed access. With a plain `firstVertex` member the
  base address stays in a register, as in retail.
- `edge < shape->GetVertexCount()` in the loop condition gives the retail `cmp` and `bge`.
- The block order comes from the traces of the bb-reorder pass. `-fdump-ipa-all-details` (file
  `.040t.profile`) and `-fdump-rtl-bbro-details` show the frequencies and the traces. In form 4 the
  second TestSegment test has frequency 350 and its trace continues into the closest test.

## Next hypotheses

- Look for one spilled value too many near the top of the function, since the frame is 8 bytes too
  large in all six forms. Compare the live values across the shape loop with the retail slots.
- Look for source that lowers the frequency of the non-mesh code below that of the closest test, for
  example an inline helper that returns the height range or the entry height.
- For the vertex lookup, try an inline helper that takes the index, or a conditional index instead of
  a conditional vertex.

## View changes in LevelObject.cpp

```diff
diff --git a/src/game/world/LevelObject.cpp b/src/game/world/LevelObject.cpp
index a4ea909e..94a90dfd 100644
--- a/src/game/world/LevelObject.cpp
+++ b/src/game/world/LevelObject.cpp
@@ -3,7 +3,7 @@
 // bodies of the former per-function units (LevelObject.cpp, LevelObjectAccessors.cpp ...
 // LevelObjectWithinRange.cpp and the unintegrated misc-2 LevelObject units) on one class
 // view. Functions appear in retail address order.
-// Not reconstructed here yet: TestRay, Load, disable and the static
+// Not reconstructed here yet: Load, disable and the static
 // initializer. WarmUp is the empty base default.
 //
 // Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
@@ -35,6 +35,7 @@
 // the retail loads and stores; gaps are unobserved padding.

 extern "C" double sqrt(double);
+extern "C" float sqrtf(float);
 extern "C" void* memset(void* destination, int value, unsigned int size);
 extern "C" unsigned int strlen(const char* text);
 extern "C" char* strcpy(char* dst, const char* src);
@@ -52,7 +53,19 @@ public:
     {
         return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
     }
+    vector3d<T> operator+(const vector3d<T>& other) const
+    {
+        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
+    }
     vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
+    vector3d<T>& operator=(const vector3d<T>& other)
+    {
+        X = other.X;
+        Y = other.Y;
+        Z = other.Z;
+        return *this;
+    }
+    vector3d<T>& normalize();
     T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X * X + Y * Y + Z * Z))); }
     T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
     T getDistanceFrom(const vector3d<T>& other) const
@@ -214,6 +227,11 @@ public:
     glitch::scene::ICameraSceneNode* camera;        // +0x00
 };

+class b2World;
+class b2Shape;
+class b2PolygonShape;
+struct Box2DUserInfo;
+
 // Only the two physics-info words read by GetMatID/GetTriID.
 struct PhysicsInfo {
     unsigned short materialID;                      // +0x00
@@ -225,7 +243,16 @@ public:
     ~PhysicAttributes();
     void Init(unsigned short matID, unsigned short triID, const Vector3& position);

-    unsigned char unobserved0[0x30];
+    static bool IntersectRayCapping(const Vector3& origin, const Vector3& direction,
+                                    b2PolygonShape* shape, Box2DUserInfo* info, float* t,
+                                    Vector3* point, Vector3* normal);
+    float IntersectSegmentWithHeightMap(const Vector3& start, const Vector3& end, Vector3* point,
+                                        Vector3* normal);
+
+    static b2World* s_world;
+
+    int index;                                      // +0x00
+    unsigned char unobserved4[0x2c];
     PhysicsInfo* info;                              // +0x30
 };

@@ -308,6 +335,8 @@ public:
     virtual void slot1();
     virtual void removeObject(LevelObject* object);                         // +0x08

+    static bool isCharacter(const LevelObject* object);
+    static bool isVehicle(const LevelObject* object);
     int GetMetatypeFromName(const char* name);
     void Add(LevelObject* object, int list);
     void AddGameObjectOfType(int type);
@@ -396,6 +425,9 @@ public:
     bool isEnabled() const;
     bool canSeeLevelObject(LevelObject* other, Vector3& point);
     bool isVisibleOnScreen();
+    bool TestRay(const Vector3& start, const Vector3& direction, bool useMesh, bool useHeightMap,
+                 bool moving, Vector3* hitPoint, Vector3* hitNormal, b2Shape** hitShape,
+                 Vector3* freePoint);
     bool isWithinRange(float range);
     void SetName(const char* name);
     void showHighlight(int id);
@@ -418,7 +450,8 @@ public:
     unsigned char objectType;                       // +0x24, metatype, index into s_type
     unsigned char highlightPoolID;                  // +0x25
     unsigned char highlight;                        // +0x26
-    // +0x28: bits 0-1 frame actions (3 = none), bits 2-5 map icon (15 = none).
+    // +0x28: bits 0-1 frame actions (3 = none), bits 2-5 map icon (15 = none), bits 6-8
+    // obstacle avoidance state of TestRay.
     unsigned short packedProperties;
 };

```

Free recheck 2026-12-25 (not counted): `LevelObjectTestRay.cpp` in today's `LevelObject.cpp`: 7972/7908, 5746 differing bytes.

## Round 32 (2026-12-25, r32-w4): note read only, nothing rebuilt or compiled, 15 attempts in total

Two effects proved by matches in this round may help the next visit. A repeated test that GCC removes after the profile pass lowers the blocks
behind it without an instruction, which could bring the second TestPoint block (119) below the back-hit block (66 to 109). An int that holds a bool
call and is tested with `> 0` adds the 73 percent estimate, which would raise `frontHit || backHit`. Neither was tried here.
