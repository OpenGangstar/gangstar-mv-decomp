# Character::setAnimation2(int, float, bool, int, int, callback) (0x30f828, 252 B) - nonmatching

Source: `CharacterSetAnimation2.cpp`. Externals: AnimationManager getInstance/getAnimation/
getAnimationDescriptor/isSubAnimation/isFullAnimation/canBeInterrupted, ScriptManager getInstance/
isInCinematic, CharacterAnimator isSubAnimationEnded/isMainAnimationEnded.
The current form has the same size, and the logic is confirmed from the retail branches.
Two issues remain:
1. Register allocation. Retail keeps `speed` in r7 and computes `this+44` (the animator) after
   AnimationManager::getInstance(), in r8. Ours hoists `this+44` into r7 and keeps `speed` in r8.
2. Block placement. Retail falls through from `isSubAnimation(current)` into `isSubAnimationEnded`,
   and the isFull/canBeInterrupted(queued) block is out of line. Ours places the subEnded block out
   of line.
Attempts (5): nested ifs; one `||`/`&&` condition (larger); cinematic early-return with a duplicated
play call (larger, not cross-jumped); a negated sub-block condition (larger); nested ifs with
separate returns (current, same size).

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The registers of the saved form agree with retail; point 1 above is out of date. Only the block order differs. By simulation, retail needs at most 39% for the
tests after `isInCinematic()`, at least 50% for `isSubAnimationEnded()` and at most 39% for the full-animation test. One condition stored in a bool
gives these values and retail's order. Form proposed (medium). The form "one condition (larger)" listed above may be close to it; its text was not kept.

## Round 22 (r22-x1; not compiled, no attempt added)

One extra compile of the round 21 text was approved, but the text cannot go into `src/game/characters/Character.cpp` word for word.
It uses the standalone view of `CharacterSetAnimation2.cpp`: `dispatch->playAnimation` (a data member at +0, where the
polymorphic class of the unit has its vptr), a member object `animator` (a base class in the unit), the type `AnimationDescriptor`, and
`resetBlendTime`, `defaultBlendTime`, `requestedAnimation`, `mainAnimation` and `queuedAnimation`. `currentAnimation` and
`subAnimation` exist in the unit at other offsets. A text written for the merged unit needs a new approval.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: at least 6. The saved form was rebuilt: 110 differing bytes, block order only. The round 21 text is now written for the
merged `Character.cpp`. In that unit `animationSet` and the base `CharacterAnimator` give two address expressions that GCC does not join,
which probably explains the 157 bytes measured there; the new text uses one local reference to the base. Proposed (medium). Not compiled.
