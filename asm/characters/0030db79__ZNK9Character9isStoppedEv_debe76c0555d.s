/* _ZNK9Character9isStoppedEv
 * Character::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54594
 * Address: 0x0030db79  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54594
 * Status: analysis listing
 */

0030db78 <_ZNK9Character9isStoppedEv>:
  30db78:	b570      	push	{r4, r5, r6, lr}
  30db7a:	238a      	movs	r3, #138
  30db7c:	00db      	lsls	r3, r3, #3
  30db7e:	5cc3      	ldrb	r3, [r0, r3]
  30db80:	1c04      	adds	r4, r0, #0
  30db82:	2b00      	cmp	r3, #0
  30db84:	d10d      	bne.n	30dba2 <_ZNK9Character9isStoppedEv+0x2a>
  30db86:	6803      	ldr	r3, [r0, #0]
  30db88:	2586      	movs	r5, #134
  30db8a:	006d      	lsls	r5, r5, #1
  30db8c:	595b      	ldr	r3, [r3, r5]
  30db8e:	4798      	blx	r3
  30db90:	2800      	cmp	r0, #0
  30db92:	d009      	beq.n	30dba8 <_ZNK9Character9isStoppedEv+0x30>
  30db94:	6823      	ldr	r3, [r4, #0]
  30db96:	1c20      	adds	r0, r4, #0
  30db98:	595b      	ldr	r3, [r3, r5]
  30db9a:	4798      	blx	r3
  30db9c:	f038 fac8 	bl	346130 <_ZNK7Vehicle9isStoppedEv>
  30dba0:	bd70      	pop	{r4, r5, r6, pc}
  30dba2:	f7fe ffe7 	bl	30cb74 <_ZNK9Character21hasReachedDestinationEv>
  30dba6:	e7fb      	b.n	30dba0 <_ZNK9Character9isStoppedEv+0x28>
  30dba8:	1c20      	adds	r0, r4, #0
  30dbaa:	2153      	movs	r1, #83
  30dbac:	302c      	adds	r0, #44
  30dbae:	f027 fd33 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30dbb2:	e7f5      	b.n	30dba0 <_ZNK9Character9isStoppedEv+0x28>
