# CappingCollisionManager::arrange research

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
