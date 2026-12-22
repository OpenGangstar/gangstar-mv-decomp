# CustomSceneNodeAnimatorSet::applyAnimationValues (0x2dc879, 294 B)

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
