/* _ZNK17CharacterAnimator16isAnimationEndedEb
 * CharacterAnimator::isAnimationEnded(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59205
 * Address: 0x00334be1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59205
 * Status: analysis listing
 */

00334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>:
  334be0:	b510      	push	{r4, lr}
  334be2:	2900      	cmp	r1, #0
  334be4:	d102      	bne.n	334bec <_ZNK17CharacterAnimator16isAnimationEndedEb+0xc>
  334be6:	f7ff fff5 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  334bea:	bd10      	pop	{r4, pc}
  334bec:	f7ff ffec 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  334bf0:	e7fb      	b.n	334bea <_ZNK17CharacterAnimator16isAnimationEndedEb+0xa>
