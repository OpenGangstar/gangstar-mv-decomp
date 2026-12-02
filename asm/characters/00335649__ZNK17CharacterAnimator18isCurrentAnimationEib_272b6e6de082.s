/* _ZNK17CharacterAnimator18isCurrentAnimationEib
 * CharacterAnimator::isCurrentAnimation(int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64210
 * Address: 0x00335649  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64210
 * Status: analysis listing
 */

00335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>:
  335648:	b510      	push	{r4, lr}
  33564a:	2a00      	cmp	r2, #0
  33564c:	d102      	bne.n	335654 <_ZNK17CharacterAnimator18isCurrentAnimationEib+0xc>
  33564e:	f7ff ffd3 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  335652:	bd10      	pop	{r4, pc}
  335654:	f7ff ffe0 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  335658:	e7fb      	b.n	335652 <_ZNK17CharacterAnimator18isCurrentAnimationEib+0xa>
