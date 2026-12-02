/* _ZNK9Character13isBehindCoverEv
 * Character::isBehindCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63127
 * Address: 0x0030d9c1  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63127
 * Status: analysis listing
 */

0030d9c0 <_ZNK9Character13isBehindCoverEv>:
  30d9c0:	b510      	push	{r4, lr}
  30d9c2:	1c04      	adds	r4, r0, #0
  30d9c4:	342c      	adds	r4, #44
  30d9c6:	1c20      	adds	r0, r4, #0
  30d9c8:	2156      	movs	r1, #86
  30d9ca:	f027 fe25 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9ce:	2800      	cmp	r0, #0
  30d9d0:	d001      	beq.n	30d9d6 <_ZNK9Character13isBehindCoverEv+0x16>
  30d9d2:	2001      	movs	r0, #1
  30d9d4:	bd10      	pop	{r4, pc}
  30d9d6:	1c20      	adds	r0, r4, #0
  30d9d8:	21a6      	movs	r1, #166
  30d9da:	f027 fe1d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9de:	2800      	cmp	r0, #0
  30d9e0:	d1f7      	bne.n	30d9d2 <_ZNK9Character13isBehindCoverEv+0x12>
  30d9e2:	1c20      	adds	r0, r4, #0
  30d9e4:	21a8      	movs	r1, #168
  30d9e6:	f027 fe17 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9ea:	2800      	cmp	r0, #0
  30d9ec:	d1f1      	bne.n	30d9d2 <_ZNK9Character13isBehindCoverEv+0x12>
  30d9ee:	1c20      	adds	r0, r4, #0
  30d9f0:	2154      	movs	r1, #84
  30d9f2:	f027 fe11 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d9f6:	2800      	cmp	r0, #0
  30d9f8:	d1eb      	bne.n	30d9d2 <_ZNK9Character13isBehindCoverEv+0x12>
  30d9fa:	1c20      	adds	r0, r4, #0
  30d9fc:	2179      	movs	r1, #121
  30d9fe:	f027 fe0b 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30da02:	e7e7      	b.n	30d9d4 <_ZNK9Character13isBehindCoverEv+0x14>
