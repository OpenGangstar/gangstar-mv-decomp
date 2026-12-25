# CustomSceneNodeAnimatorSet::applyAnimationValues (0x2dc879, 294 B)

## Update 2026-12-25: matched (r30-w5, attempt 10)

EXACT in `tu-custom-scene-node-animator` (294 bytes). Attempts 9 and 10 of this visit:

9. `if (getTargetCount() || timelineCtrl)` with +0x18 as `boost::intrusive_ptr<scene::ITimelineController>` (safe-bool
   conversion). 290 B, the same layout as forms 7 and 8.
10. the same members tested through an inline helper with three returns: `if (getTargetCount()) return true;
    if (timelineCtrl) return true; return false;`. Exact.

Cause: the condition ends in a join block that VRP threads completely. The join block is reused for the body, and it keeps
the frequency of the first predecessor (in PHI order) that leads to the body. With `a || b` the two true edges share one
block and the PHI order is controller, false, count, so the body gets the frequency of the controller edge (831), less than the
controller block (1154). Block reordering then starts a trace at the controller block and pulls the body behind it. With a
separate `return true` for each test the count edge comes first, the body gets 1155 against 1154, its trace starts first and
the controller block stays alone. Its test (85% for a non-null pointer) is then inverted, which gives `bne body; b exit`.
The PHI order was read from the dumps of form 9; the frequencies were checked with the block reordering simulator before
form 10 was compiled.

The text below is the history before the match. The saved source it names was removed.

Source: `AnimatorSetApplyValues.cpp`. Externals:
- CSceneNodeAnimatorSet::applyAnimationValues and getAnimationData
- ISceneNodeAnimator::updateTime
- CAnimationSet::getDatabase and getBinding
- CustomSceneNodeAnimatorFilter::isFiltered
- SAnimationAccessor::applyValue
- __aeabi_uidivmod (PLT)

Status: nonmatching after 6 attempts. The kept attempt (3) is the same
size, 294 B, and differs in one branch.

Matches: the whole body. That covers:
- the filter-count deferral to the base class and the target or pending
  check
- updateTime, then the timeline frame or `time % duration`
- the loop flag (loopMode != 1) and the context byte +13 from the database
  chain
- the filtered target loop with getBinding(i + offset)
- the channel applier (animation set slot 9, then slot 28)
- the type-2 accessor applyValue

Remaining difference at +0xe2, in the out-of-line second half of
`getTargetCount() || pendingTargets`: retail branches `bne` to the body
and falls into `b` to the exit. Ours branches `beq` to the exit and falls
into `b` to the body. The instruction count is the same.

Source-shape findings:
- Retail's block layout needs top-level `if (count > 0) {...} else base()`
  with nested ifs. With early returns or `continue` the layout is wrong.
- Loading `binding->track` into a local before getAnimationData matches
  retail's load order.

Tried, all with a size change: an early return for the inactive check, an
inverted top-level if/else, and a pointer-typed +0x18 field.

Round 12 retry: an inverted top-level if (`filter.count <= 0` calls the
base first) fixes the block order for the sibling
`computeAnimationValues` (now EXACT). Here it gives a 13-line diff, worse
than the kept attempt: the `pendingTargets` test moves inline. So do the
else-if form and `!a && !b` with an empty then-branch, which is worse
still.

## Round 21 diagnosis (r21-d9), no proposal

The kept form was recompiled unchanged (standalone flags and `tu-custom-scene-node-animator`): 3 bytes at +0xe2, both times.

Neither successor of the `pendingTargets` block follows it, so GCC's `fixup_reorder_chain` adds a jump. It keeps the conditional
branch as RTL expansion wrote it, and inverts it only if its probability is below 50%. Here the test is exactly 50%, and expansion wrote
"branch to the exit" because the body is the next block. Retail needs one of these:

- an exit probability below 50% for the second test. Nested tests with an early return
  (`if (!getTargetCount()) { if (!pendingTargets) return; }`) give 39%: no temporary is made for `||`, and the
  early-return heuristic applies to the `pendingTargets` block itself. But then the base call gets
  frequency 413 against 436 for the accessor block, and the block reordering simulator swaps these two blocks. It gives
  retail's order when the test `count > 0` has 55% to 68% (now 73%);
- or an expansion in which the body does not follow the `pendingTargets` block.

A source that gives one of them without moving a block was not found. Attempts: 6.

Free recheck 2026-12-25 (not counted): `AnimatorSetApplyValues.cpp` in today's `tu-custom-scene-node-animator`: 294/294, 3 differing bytes.

## Round 29 (r29-w6, 2026-12-25): 2 attempts, total 8, parked

The kept form was rebuilt unchanged first (294/294, 3 bytes). It stays the best form.

New evidence: +0x18 is a pointer, not a count. `ISceneNodeAnimator::updateTime` (0x49c6dc) loads it, tests it and calls slot 4 of
its vtable, and the engine's own `CSceneNodeAnimatorSet::applyAnimationValues` (0x498f70) has the same `count || pointer` test.

Forms compiled, both 290 B (the `pendingTargets` test moves in line, everything else equal):
7. kept form with `void* timelineCallback` at +0x18;
8. `if (filter().hasFilter())` (helper with two returns), then
   `const int targetCount = getTargetCount(); if (targetCount == 0 && timelineCallback == 0) return;`.

Cause, from the bbro and profile dumps (E = entry frequency): round 2 of the block reordering joins the callback block and the body
when the edge between them has at least 0.2 E. The kept form has 0.73 * 0.5 * 0.5 = 0.18 E and stays apart. A pointer test gives
0.73 * 0.5 * 0.85 = 0.31 E and is joined. In form 8 the test of a plain local also gets the call heuristic, so the callback block has
71% instead of 50%. The helper is folded early and leaves 73%.

What retail needs: the callback block ends in `bne body`, so either the body probability is above 50% and the edge stays below 0.2 E
(with a pointer: filter test below 47%, or `getTargetCount()` true in at least 68% of the cases), or the callback block is not directly in
front of the body in the block chain at expand (for example because jump threading made it as a copy at the end of the function).
Next visit: look for a natural source with one of these two properties.
