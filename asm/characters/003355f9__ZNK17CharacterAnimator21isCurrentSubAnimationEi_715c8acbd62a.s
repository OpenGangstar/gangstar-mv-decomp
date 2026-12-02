/* _ZNK17CharacterAnimator21isCurrentSubAnimationEi
 * CharacterAnimator::isCurrentSubAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49361
 * Address: 0x003355f9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49361
 * Status: analysis listing
 */

003355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>:
  3355f8:	b570      	push	{r4, r5, r6, lr}
  3355fa:	23cc      	movs	r3, #204
  3355fc:	1c0e      	adds	r6, r1, #0
  3355fe:	009b      	lsls	r3, r3, #2
  335600:	1c04      	adds	r4, r0, #0
  335602:	58c5      	ldr	r5, [r0, r3]
  335604:	f769 fe22 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  335608:	1c32      	adds	r2, r6, #0
  33560a:	1c21      	adds	r1, r4, #0
  33560c:	f7fa fbf8 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  335610:	1a28      	subs	r0, r5, r0
  335612:	4245      	negs	r5, r0
  335614:	4168      	adcs	r0, r5
  335616:	bd70      	pop	{r4, r5, r6, pc}
