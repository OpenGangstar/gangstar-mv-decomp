/* _ZN21ManagedBroadPhasePairC2EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb
 * ManagedBroadPhasePair::ManagedBroadPhasePair(b2Shape*, glitch::core::aabbox3d<float>, b2Shape*, glitch::core::aabbox3d<float>, bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60806
 * Address: 0x002a30a1  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60806
 * Status: analysis listing
 */

002a30a0 <_ZN21ManagedBroadPhasePairC2EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb>:
  2a30a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a30a2:	4647      	mov	r7, r8
  2a30a4:	b480      	push	{r7}
  2a30a6:	ad06      	add	r5, sp, #24
  2a30a8:	cd10      	ldmia	r5!, {r4}
  2a30aa:	4e1d      	ldr	r6, [pc, #116]	(2a3120 <_ZN21ManagedBroadPhasePairC2EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb+0x80>)
  2a30ac:	782d      	ldrb	r5, [r5, #0]
  2a30ae:	46a8      	mov	r8, r5
  2a30b0:	ad08      	add	r5, sp, #32
  2a30b2:	782d      	ldrb	r5, [r5, #0]
  2a30b4:	46ac      	mov	ip, r5
  2a30b6:	ad09      	add	r5, sp, #36
  2a30b8:	782f      	ldrb	r7, [r5, #0]
  2a30ba:	6001      	str	r1, [r0, #0]
  2a30bc:	6086      	str	r6, [r0, #8]
  2a30be:	6206      	str	r6, [r0, #32]
  2a30c0:	6811      	ldr	r1, [r2, #0]
  2a30c2:	60c6      	str	r6, [r0, #12]
  2a30c4:	6246      	str	r6, [r0, #36]
  2a30c6:	6081      	str	r1, [r0, #8]
  2a30c8:	6851      	ldr	r1, [r2, #4]
  2a30ca:	6106      	str	r6, [r0, #16]
  2a30cc:	6286      	str	r6, [r0, #40]
  2a30ce:	60c1      	str	r1, [r0, #12]
  2a30d0:	25fe      	movs	r5, #254
  2a30d2:	6891      	ldr	r1, [r2, #8]
  2a30d4:	05ad      	lsls	r5, r5, #22
  2a30d6:	6145      	str	r5, [r0, #20]
  2a30d8:	62c5      	str	r5, [r0, #44]
  2a30da:	6101      	str	r1, [r0, #16]
  2a30dc:	68d1      	ldr	r1, [r2, #12]
  2a30de:	6185      	str	r5, [r0, #24]
  2a30e0:	61c5      	str	r5, [r0, #28]
  2a30e2:	6305      	str	r5, [r0, #48]
  2a30e4:	6345      	str	r5, [r0, #52]
  2a30e6:	6141      	str	r1, [r0, #20]
  2a30e8:	6911      	ldr	r1, [r2, #16]
  2a30ea:	6952      	ldr	r2, [r2, #20]
  2a30ec:	6043      	str	r3, [r0, #4]
  2a30ee:	6823      	ldr	r3, [r4, #0]
  2a30f0:	61c2      	str	r2, [r0, #28]
  2a30f2:	6181      	str	r1, [r0, #24]
  2a30f4:	6203      	str	r3, [r0, #32]
  2a30f6:	6863      	ldr	r3, [r4, #4]
  2a30f8:	4642      	mov	r2, r8
  2a30fa:	6243      	str	r3, [r0, #36]
  2a30fc:	68a3      	ldr	r3, [r4, #8]
  2a30fe:	6283      	str	r3, [r0, #40]
  2a3100:	68e3      	ldr	r3, [r4, #12]
  2a3102:	62c3      	str	r3, [r0, #44]
  2a3104:	6923      	ldr	r3, [r4, #16]
  2a3106:	6303      	str	r3, [r0, #48]
  2a3108:	6963      	ldr	r3, [r4, #20]
  2a310a:	6343      	str	r3, [r0, #52]
  2a310c:	2338      	movs	r3, #56
  2a310e:	54c2      	strb	r2, [r0, r3]
  2a3110:	233a      	movs	r3, #58
  2a3112:	4662      	mov	r2, ip
  2a3114:	54c2      	strb	r2, [r0, r3]
  2a3116:	2339      	movs	r3, #57
  2a3118:	54c7      	strb	r7, [r0, r3]
  2a311a:	bc04      	pop	{r2}
  2a311c:	4690      	mov	r8, r2
  2a311e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a3120:	bf800000 	.word	0xbf800000
