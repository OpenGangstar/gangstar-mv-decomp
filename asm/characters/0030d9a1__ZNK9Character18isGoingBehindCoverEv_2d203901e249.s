/* _ZNK9Character18isGoingBehindCoverEv
 * Character::isGoingBehindCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52635
 * Address: 0x0030d9a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52635
 * Status: analysis listing
 */

0030d9a0 <_ZNK9Character18isGoingBehindCoverEv>:
  30d9a0:	b510      	push	{r4, lr}
  30d9a2:	1c04      	adds	r4, r0, #0
  30d9a4:	342c      	adds	r4, #44
  30d9a6:	1c20      	adds	r0, r4, #0
  30d9a8:	2180      	movs	r1, #128
  30d9aa:	f027 fe35 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9ae:	1c03      	adds	r3, r0, #0
  30d9b0:	2001      	movs	r0, #1
  30d9b2:	2b00      	cmp	r3, #0
  30d9b4:	d103      	bne.n	30d9be <_ZNK9Character18isGoingBehindCoverEv+0x1e>
  30d9b6:	1c20      	adds	r0, r4, #0
  30d9b8:	2181      	movs	r1, #129
  30d9ba:	f027 fe2d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9be:	bd10      	pop	{r4, pc}
