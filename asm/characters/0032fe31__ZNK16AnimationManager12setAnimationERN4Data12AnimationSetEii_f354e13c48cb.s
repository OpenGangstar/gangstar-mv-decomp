/* _ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii
 * AnimationManager::setAnimation(Data::AnimationSet&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69216
 * Address: 0x0032fe31  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69216
 * Status: analysis listing
 */

0032fe30 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>:
  32fe30:	0092      	lsls	r2, r2, #2
  32fe32:	1889      	adds	r1, r1, r2
  32fe34:	604b      	str	r3, [r1, #4]
  32fe36:	4770      	bx	lr
