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
