/* _ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi
 * AnimationManager::getAnimation(Data::AnimationSet const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59008
 * Address: 0x0032fe01  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59008
 * Status: analysis listing
 */

0032fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>:
  32fe00:	0092      	lsls	r2, r2, #2
  32fe02:	1889      	adds	r1, r1, r2
  32fe04:	6848      	ldr	r0, [r1, #4]
  32fe06:	4770      	bx	lr
