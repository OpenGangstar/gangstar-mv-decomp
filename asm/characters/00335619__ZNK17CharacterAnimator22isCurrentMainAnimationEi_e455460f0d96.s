/* _ZNK17CharacterAnimator22isCurrentMainAnimationEi
 * CharacterAnimator::isCurrentMainAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59532
 * Address: 0x00335619  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59532
 * Status: analysis listing
 */

00335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>:
  335618:	b570      	push	{r4, r5, r6, lr}
  33561a:	1c05      	adds	r5, r0, #0
  33561c:	1e0c      	subs	r4, r1, #0
  33561e:	da06      	bge.n	33562e <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x16>
  335620:	23c0      	movs	r3, #192
  335622:	009b      	lsls	r3, r3, #2
  335624:	58c0      	ldr	r0, [r0, r3]
  335626:	1b04      	subs	r4, r0, r4
  335628:	4260      	negs	r0, r4
  33562a:	4160      	adcs	r0, r4
  33562c:	bd70      	pop	{r4, r5, r6, pc}
  33562e:	23c4      	movs	r3, #196
  335630:	009b      	lsls	r3, r3, #2
  335632:	58c6      	ldr	r6, [r0, r3]
  335634:	f769 fe0a 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  335638:	1c29      	adds	r1, r5, #0
  33563a:	1c22      	adds	r2, r4, #0
  33563c:	f7fa fbe0 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  335640:	1a30      	subs	r0, r6, r0
  335642:	4246      	negs	r6, r0
  335644:	4170      	adcs	r0, r6
  335646:	e7f1      	b.n	33562c <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x14>
