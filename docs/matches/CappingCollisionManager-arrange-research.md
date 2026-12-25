# CappingCollisionManager::arrange (`_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_`, 0x2a6794, 188 B)

## Update 2026-12-26: matched (r43-w5, attempt 22)

The function is exact in the linked `tu-physic-attributes` unit; every other function of the unit stays exact. Three attempts were used in this visit, 22 in total. All are
changes of attempt 14.

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 20 | one `index` and one `capping`, both overwritten with the second shape's values when the first index is -1, one test of `index` behind | 168 | 59 |
| 21 | both index tests through `hasBatchSegment` with three returns (null, -1, end), and an empty trace call in the null branch at the start | 188 | 3, block order right |
| **22, landed** | as 21, a second empty trace call in front of the test of the second shape | 188 | 0 |

**Block order.** Retail copies the shared type test behind the second arm. The compiler does that late enough only if the type test is a trace of its own. The first
arm must therefore be reached by an edge of at least half of the entry frequency, while its own block has less than half and so does not continue into the type test:

- a condition with the helper is a flag that is tested once more. `vrp1` threads all three edges into that test. The first arm gets the frequency of the `return true` block
  (4853), but the block of the first index test takes over the frequency of the whole region (7929) when the null test disappears, so its edge still carries 72% of that (5709);
- the kept block goes to the target of the first incoming edge, the null return. It is merged with the block that reads the second index, which then has only 1189. It is
  started after the join block for that reason. The null test has to be the first return of the helper;
- the edge needs 0.72 times the frequency of the region, so passing the null test at the start must have at least 69.5%. With the early return alone it has 61%. A call in the null
  branch adds the call estimate and gives 79%.

The conclusions of rounds 34 to 41, that estimates cannot separate the type test, assumed that a block and the edges into it have matching frequencies. Threading breaks that.

**Registers.** Attempt 21 had r1 and r3 exchanged in the second arm. The allocator orders the second index and the segment stride by their weighted uses: 478 against 484. With a call in front of the
second test the second arm gets 29% instead of 50%, the block behind its test drops from 2426 to 1407, and the index comes first.

**What is inferred.** The helper `hasBatchSegment`, its name, its null test and its three returns, and the two empty `trace` calls. Retail holds no code for them. The trace device itself was already
in the file for `isIntersectingZ`; it moved in front of `arrange`. The landed source makes the compiler number its two `AStarList` clones 3 and 4 instead of 2 and 3, so the keys of these two uncredited
local extras changed in the config; their bytes and retail addresses did not.

The rest of this file is the history of the earlier attempts. The source of attempt 14 that it mentions was removed; it is in the Git history as `nonmatching/world/CappingArrange.cpp`.

## Earlier notes

Inactive source for `_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_`
(0x2a6794, 188 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- `bool SSegmentExt::isCapping() const { return type == 6; }` (`type` is the short at +0)
- `SSegmentExt* BatchMesh::getSegmentExt(int index) const`, which returns
  `*reinterpret_cast<SSegmentExt**>(segments + segmentStride * index + 44)`

Best measured diff: 180 code bytes against 184, 18 normalized lines, block layout only.
Retail puts the join block before the second-segment block, and assigns `first = second`
in a block of its own after the owner null test.

About eight forms were tried: nested and early-return null tests, reversed `||` operands,
one or two returns of the null pair, and the capping test written inline or as a helper.

Next hypothesis: the layout follows GCC's branch predictions, which differ between a
condition written in place and one returned by an inline helper. Try helpers for the
owner tests, and dump `-fdump-tree-profile-details` for each form.

## Round 21 (r21-d2, no attempt used)

Cause of the block order: the block that joins the null returns has frequency 1574 and the block that reads the second segment 1708; retail needs the opposite
order. Early `return ShapePair(0, 0)` after the capping test raises the first to about 2125. Two more things are needed and not found: both capping flags are only
moved up when a null return stands between them and the join, and the last owner test sends the non-null case to the last block with less than
50%. No complete form. Attempts: 8, over the limit.

Free recheck 2026-12-25 (not counted): `CappingArrange.cpp` in today's `tu-physic-attributes`: 184/188 bytes, 59 differing bytes.

## Round 29 (r29-w1): attempts 9 to 12, one block out of place

The unit's name for `getSegmentExt` is `getExt`. Sizes include the pool; retail has 188 bytes, of which two are alignment.

- Attempt 9: `return ShapePair(0, 0)` after each capping test, and the owner in a local (`owner = data1->owner; if (!owner) { ...; owner =
  data2->owner; first = second; } if (!owner) return ShapePair(0, 0);`): 188 bytes, 91 different.
- Attempt 10: two flags set in the arms and tested afterwards (`if (!firstCapping && !secondCapping)`): 184 bytes, 98 different. The first test
  goes to the join with 69%, so the join is placed directly behind it.
- Attempt 11: a flag only for the first shape, tested in its arm and used again in `capping = firstCapping ? first : second`: 184 bytes, 67 different.
- **Attempt 12, now the saved source:** the same with a flag for the second shape: 184 bytes, 67 different.

Confirmed causes:

- The last owner test. The single test of the local gets 85% for not null. Jump threading takes the path with `data1->owner` away
  from that edge, so the rest of it falls below 50%. `first = second` is then not moved up and lands in the last block, as in
  retail. All of retail's code from the owner test of the second body to the end agrees since attempt 9.
- The copies `capping = first` and `capping = second` are moved in front of their tests by if-conversion, either because the
  copy block follows its test with another block behind it, or because the edge has at least 50%. A flag with two uses
  removes the 72% prediction of `type != 6` and gives exactly 50%. Attempts 11 and 12 have both copies in retail's place.

Remaining difference in attempts 11 and 12: only the position of the join block (`if (!data1->owner)` and the store of the pair). Retail has it before the block that reads the
second segment index, ours after it, and three bytes of branches follow from that. In the block reordering pass the join starts its own trace, and the
connect step puts every unconnected trace that ends with an edge to it in front of it, here the second capping test. Retail's order needs another block
that leads into the join with a higher probability, such as a separate copy block for the first shape, but this
copy has already moved up in retail. The simulator (`rollout/bbro-sim`) found no change of one or two probabilities in the graph of attempt 11
that gives retail's order.

Next: a form whose join has one more predecessor block at the time of block reordering. Attempts so far: 12.

## Round 30 (r30-w1): attempt 13, same distance, simpler source

One result variable instead of the flags: `capping = 0`; each arm sets it to its shape when `type == 6`; `if (!capping) return ShapePair(0, 0);`;
the tail as in the saved source. 184 bytes, 67 different. Everything up to the end of the second null return (+0x6a) agrees, and all blocks agree in
content. Only two things are left: the join block stands behind the second segment test instead of in front of it, and `capping = second` is
not moved in front of its test (its arm has 28% here and falls through into the join).

Reading of the block reordering pass: the join gets a trace of its own, and the second segment test is an unconnected trace that ends
with an edge to it, so it is always connected in front. Retail's order needs a trace [X, join] in which X is a block that only leads from the first test
to the join and is empty by the time of the final code. No source form for X was found. Attempts so far: 13.

Round 31, 2026-12-25 (r31-w1): form 13 was rebuilt in the present unit, 184 bytes and 67 different as before. No attempt used (13 in
total). `PhysicAttributes::~PhysicAttributes` showed that a cleanup region with two ways out is copied for each way. That does not
give the missing block here, because every path behind the mesh pointer leaves through a `return`, which counts as one way out.

Round 32, 2026-12-25 (r32-w1): form 13 was rebuilt again with dumps, 184 bytes and 67 different as before. No attempt used (13 in total). The block order
simulator puts the blocks 19 and 14, 15 the other way round than the compiler here, so its results for this function are only a guide. An empty block that is
kept by a constructor label was considered for the missing block. It was rejected without a compile, on the assumption that such a block is gone before
the blocks are reordered; this was not checked in a dump.

## Round 34 (r34-w6): rebuilt with dumps, no attempt used (13 in total)

Form 13 was rebuilt in the present unit: 184 bytes, 67 different, as before. The details of the `bbro` dump settle two open points:

- The block reordering pass starts with a clean-up of its own. It deletes the two blocks that are empty by then (`deleting block 9`, `deleting block 23`), so an empty
  block in front of the join cannot survive until the traces are built. This confirms the assumption of round 32.
- The trace that ends with the second segment test always comes directly in front of the join. If the join's trace is handled first, it pulls that trace in as its best
  predecessor. If the other trace is handled first, it takes the join as its successor, unless a separate null return with a higher probability is free. Neither gives
  retail's order. The missing block must therefore contain instructions while the blocks are ordered and lose them in the clean-up behind it, where equal tails are merged.

Next: a form in which the first shape's arm has a tail of its own that is equal to another block, so that it is merged after the reordering.

## Round 35 (r35-w6): rebuilt with dumps, no attempt used (13 in total)

The saved source was rebuilt in the present unit: 184 bytes, 67 different, as before. `callees.py`: 2 of 2 calls. The only difference is the place of the join
block (retail 0x6a, ours 0x84) and the branches that follow from it.

- New: the inline member `SSegmentExt::isCapping` changes 109 bytes of the matched `CollisionMesh::intersectLine`. A match has to write the test
  without a new class member. `PhysicAttributes::GetNextRandomPos` had the same problem, and free functions solved it.

Tools of the round 35 list that were checked:

- Tests or flags that change probabilities (redundant tests, `||` against `&&`, early returns, `const int`): the connect step takes the trace that ends with an
  edge to the join, whatever its probability is, so no probability gives retail's order.
- Constructor labels and by-value arguments: the labelled block is empty and the clean-up in front of the reordering deletes it (round 34).
- Late inlined helpers and freed names: they do not add a block with instructions in front of the join.

## Round 36, 2026-12-25 (r36-w3): attempts 14 and 15, simpler source, 15 in total, parked

| Attempt | Form | Bytes (retail 188) | Different |
|---|---|---|---|
| **14, now the saved source** | both arms only choose `capping` and `segment`; one type test behind them | 184 | 67 |
| 15 | as 14, `mesh` default-constructed in front of the null test and assigned afterwards | 180 | 64 |

Attempt 14 needs no flags and no new class member, so `CollisionMesh::intersectLine` and `pairExist` keep their bytes. Both copies of the
capping shape stand in retail's place. The only difference is again the position of the join block (retail 0x6a, ours 0x84) and the branches that follow from it.
Call targets: 2 of 2.

The `bbro` dump of attempt 14 shows a second way to retail's two type tests: the shared test (block 12) is copied behind the second arm when the traces are connected
(`Duplicated bb 12`). The join comes too late because the block that reads the second index has frequency 1708 and the join 1574.

Attempt 15 gives the null returns the early-return prediction, because all paths now leave through one return block. The join gets 37.8 percent instead of 28 and comes first, as in
retail. But the compiler copies the test only if one of its successors is still an unconnected trace, or if the test is a trace of its own, and
neither holds once the join stands in front. So the second arm jumps to the shared test and four instructions are missing. The null test at the
start also changes from 39 to 61 percent. The attempt changes one byte of `pairExist`.

A search with the block order simulator over the estimates of the null test, the two index tests, the type test and the owner test (about 29,000 combinations) found
no case with retail's order and a copied test. In the separate form the last block of the second arm is always connected in front of the join. Crossjumping does not run after the block
reordering in this compiler (no such message in the later dumps of the whole unit), so the idea of round 34, a tail merged after the reordering, is ruled out.

Next: a reason for the type test of the second arm to exist as a block of its own that does not end the trace of that arm. Attempts so far: 15.

## Round 37, 2026-12-26 (r37-w1): rebuilt with dumps, no attempt used (15 in total), parked

Attempt 14 was rebuilt in the present unit: 184 bytes, 67 different, as before. The devices that matched the clamped `GetHeight` in this round (empty late inlined calls, constructor
labels) were checked against the connect step of the `bbro` dump and do not help:

- With one shared type test, retail's order needs the join connected before the block that reads the second index. The compiler then copies the test only if one of its successors is still an
  unconnected trace, and both are connected by that time.
- With two type tests, the trace of the second arm ends with an edge to the join and is always connected directly in front of it. Estimates do not enter into this choice.

Both devices only change estimates or leave empty blocks, and empty blocks are deleted before the traces are built. Attempts so far: 15.

## Round 38, 2026-12-26 (r38-w1): rebuilt with dumps, no attempt used (15 in total), parked

Attempt 14 was rebuilt in the present unit: 184 bytes, 67 different, 2 of 2 calls, no other function changed. The new finding of this round (the number of a pseudo register decides where the allocator
breaks a cycle of moves at a loop entry, see `UpdateDynamicCollisions`) does not apply: the function has no loop, and only the place of the join block is wrong. A condition that the front
end stores in a temporary because it contains calls changes estimates and threading, not the connect step described in rounds 34 and 37. No form is justified. The next step of round 36 stands.

## Round 41, 2026-12-26 (r41-w1): rebuilt with dumps, no attempt used (15 in total), parked

Attempt 14 was rebuilt in the unit with the matched `UpdateDynamicCollisions`: 184 bytes, 67 different, 2 of 2 calls, no other function changed. The `bbro` dump gives the traces
`2 3 5 6 7`, `8 12 17 21 22 25`, `4`, `9 11`, `14 20`, `15 16 23 18`, `19`. Block 12 is the shared type test, 14 the join and 9 the block that reads the second index.

Round 36 left one way open: the shared type test as a trace of its own (length 1), which the compiler copies even when both of its successors are connected. It cannot be reached with the present graph:

- a block becomes the start of a trace only through a visited predecessor that does not continue into it. Both predecessors of the test (8 and 11) have it as their only successor, so the edge has the
  frequency of the predecessor;
- the limit for an edge in a round is the same as the limit for a block. A predecessor that is visited in a round therefore always takes the test into its own trace, in every round.

So estimates cannot separate the test, for any frequencies. It needs a predecessor with two successors at the time of the block reordering, and retail's code shows no second branch there. The tools of
the list (estimates, labels, late calls, order of tests) do not add one. An instruction that is still there in the pass and leaves no code later was looked for in front of the join: both copies of `capping` are
already moved in front of their tests by then, and no later pass moves instructions between blocks.

Next: only a form whose first arm ends with a test that both the block reordering and the final jump clean-up can see and only the second one removes. Attempts so far: 15.

## Round 42, 2026-12-26 (r42-w3): attempts 16 to 19, 19 in total, parked

Attempt 14 was rebuilt in the unit with the matched `isIntersectingZ`: 184 bytes, 67 different, as before. It stays the saved source. All new attempts are changes of it.

| Attempt | Form | Bytes (retail 188) | Different |
|---|---|---|---|
| 16 | both index tests through an inline helper with `return false` and `return true` | 184 | 67 |
| 17 | the first arm sets `capping`, its other way sets it to null, the second index is read under `if (!capping)`; also changes `FillPointsFromZone` | 180 | 60 |
| 18 | as 17 with a `bool found` | 184 | 67 |
| 19 | two separate null tests at the start (second shape first), and the segment of the first arm passed through a helper that returns null for null | 188 | 109 |

**What the simulator allows.** In `bbro_fixed.py` retail's order appears when the shared type test is a trace of its own and is therefore copied. That needs two things
together: about 70% (0.67 to 0.73 in the scan) for passing the null test at the start, and an edge from the first arm to the shared test that carries less than about 90%
although it is the only edge of its block. This is a result of the simulator; no compiled form has shown it. The present form has 61% and 100%.

**Why the forms do not reach it.**

- In attempt 18 `vrp1` threads both edges into the test of `found`, and the tree dump then shows the single edge of the first arm without a probability. In the `bbro` dump the
  edge has 100% again, so a value left by threading on trees does not reach the block order. The two frequencies of the arms change, which is not enough.
- Attempt 19 aimed at an edge left behind by if-conversion on RTL: a null test whose converted form needs no instruction. The test does survive to the last tree dump and leaves no code. But the
  copy `capping = first` stands in a block between the test and the shared type test, and the edge of that block has 100%. Retail has this copy in the first arm too.
- The separate null tests of attempt 19 give 81%, which is too much, and they change the registers from the start of the function.

Next: a form in which `capping = first` is not a copy on the way into the shared test, together with about 70% for the null test. Attempts so far: 19.
