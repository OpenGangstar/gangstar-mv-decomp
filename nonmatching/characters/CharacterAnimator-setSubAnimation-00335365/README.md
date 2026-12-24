# CharacterAnimator::setSubAnimation(const AnimationManager::Clip&, int) — nonmatching

- Target: `_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi`, Miami Thumb 0x335365, 328 bytes.
- Source: `CharacterAnimatorSetSubAnimation.cpp`, reconstructed from Miami retail assembly (no WCH counterpart).
- Layout: 32-byte `Clip` (id @8, weight @12, scale @16, animation @24); `CharacterAnimator` has character @0x2b8, tree @0x2d4, mainClip @0x2f8, subClip @0x318.
- Flags: the standard Miami GCC 4.4.0 set. Externals: `AnimationManager::isSubAnimation`, `AnimationManager::getFilter`, `AnimatorTreeSelector::setSubScale`, `AnimatorTreeSelector::switchAnimation`, `Character::getAnimationDataBaseID`.

## Status

The compiled output is 324 bytes against 328. All arithmetic, the branchless `blend` mask, the `id + 2` flag test, the struct copies and the call sequences match. Two differences remain:

1. Block placement. Retail puts the `id == subClip.id` (setSubScale) block at the very end, after the "main empty" block. GCC 4.4 places it before that block. Because retail's block is farther away, retail needs a `bne/b` long branch, which accounts for the 4-byte difference.
2. Register choice in the default path. Retail computes `&subClip` through r2 and copies with ldm `{r0,r1,r6}`; the compiled output uses r1 and `{r0,r2,r6}`.

## Attempts (pool round 2026-12-15, worker audio)

1. Direct form: the first compare's operands were swapped, and the size differed.
2. Hoisting `const int id = clip.id` reproduced retail's use of r8 for the later `subClip.id = id` store.
3. Swapping the source order of the compare had no effect (the compiler canonicalizes it).
4. Loading `subClip.id` into a local before `clip.id` fixed the `cmp r8, r3` order.
5. Wrapping everything in `if (id != current) {...}` with the scale update last: identical object.
6. An inline `switchAnimation(...)` argument form instead of locals: identical object. This is the kept source.

## Next hypothesis

The equal-case block placement probably comes from a different CFG shape, for example a separate inline helper or a `switch`. Both remaining differences are probably caused by the same thing.

## Diagnosis, round 21 (2026-12-24, r21-d8): cause of the layout known

The saved source gives 328 bytes with the present unit flags. In the simulator one changed probability gives retail's block order: the
branch to the block that copies into `mainClip` must be 28% instead of 13.7%. 28% is the prediction for `== -1` alone; the rest comes from the
`isSubAnimation` call in the same block. So in the original that call was not in the first block of the branch. No natural
form that separates them was found. The scratch registers r1 and r2 of the two copy blocks are also exchanged, which suggests that the default block comes
before this one in the source.

Free recheck 2026-12-25 (not counted), `CharacterAnimator::setSubAnimation` (0x335364): `CharacterAnimatorSetSubAnimation.cpp` in today's `tu-character-animator`: 326/328, 251 differing bytes.
