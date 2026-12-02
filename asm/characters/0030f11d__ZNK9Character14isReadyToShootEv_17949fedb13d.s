/* _ZNK9Character14isReadyToShootEv
 * Character::isReadyToShoot() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61311
 * Address: 0x0030f11d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61311
 * Status: analysis listing
 */

0030f11c <_ZNK9Character14isReadyToShootEv>:
  30f11c:	b570      	push	{r4, r5, r6, lr}
  30f11e:	6802      	ldr	r2, [r0, #0]
  30f120:	2388      	movs	r3, #136
  30f122:	005b      	lsls	r3, r3, #1
  30f124:	58d3      	ldr	r3, [r2, r3]
  30f126:	1c04      	adds	r4, r0, #0
  30f128:	4798      	blx	r3
  30f12a:	2800      	cmp	r0, #0
  30f12c:	d101      	bne.n	30f132 <_ZNK9Character14isReadyToShootEv+0x16>
  30f12e:	2001      	movs	r0, #1
  30f130:	bd70      	pop	{r4, r5, r6, pc}
  30f132:	1c25      	adds	r5, r4, #0
  30f134:	352c      	adds	r5, #44
  30f136:	1c28      	adds	r0, r5, #0
  30f138:	217f      	movs	r1, #127
  30f13a:	2201      	movs	r2, #1
  30f13c:	f026 fa84 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f140:	2800      	cmp	r0, #0
  30f142:	d1f4      	bne.n	30f12e <_ZNK9Character14isReadyToShootEv+0x12>
  30f144:	1c28      	adds	r0, r5, #0
  30f146:	2101      	movs	r1, #1
  30f148:	2201      	movs	r2, #1
  30f14a:	f026 fa7d 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f14e:	2800      	cmp	r0, #0
  30f150:	d00b      	beq.n	30f16a <_ZNK9Character14isReadyToShootEv+0x4e>
  30f152:	4b10      	ldr	r3, [pc, #64]	(30f194 <_ZNK9Character14isReadyToShootEv+0x78>)
  30f154:	5ce2      	ldrb	r2, [r4, r3]
  30f156:	2301      	movs	r3, #1
  30f158:	4053      	eors	r3, r2
  30f15a:	061b      	lsls	r3, r3, #24
  30f15c:	2b00      	cmp	r3, #0
  30f15e:	d1e6      	bne.n	30f12e <_ZNK9Character14isReadyToShootEv+0x12>
  30f160:	1c28      	adds	r0, r5, #0
  30f162:	f025 fd31 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30f166:	2800      	cmp	r0, #0
  30f168:	d1e1      	bne.n	30f12e <_ZNK9Character14isReadyToShootEv+0x12>
  30f16a:	1c28      	adds	r0, r5, #0
  30f16c:	2155      	movs	r1, #85
  30f16e:	2201      	movs	r2, #1
  30f170:	f026 fa6a 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f174:	2800      	cmp	r0, #0
  30f176:	d108      	bne.n	30f18a <_ZNK9Character14isReadyToShootEv+0x6e>
  30f178:	1c28      	adds	r0, r5, #0
  30f17a:	2157      	movs	r1, #87
  30f17c:	2201      	movs	r2, #1
  30f17e:	f026 fa63 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f182:	1c03      	adds	r3, r0, #0
  30f184:	2000      	movs	r0, #0
  30f186:	2b00      	cmp	r3, #0
  30f188:	d0d2      	beq.n	30f130 <_ZNK9Character14isReadyToShootEv+0x14>
  30f18a:	1c28      	adds	r0, r5, #0
  30f18c:	f025 fd1c 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30f190:	e7ce      	b.n	30f130 <_ZNK9Character14isReadyToShootEv+0x14>
  30f192:	46c0      	nop			(mov r8, r8)
  30f194:	000006ad 	.word	0x000006ad
