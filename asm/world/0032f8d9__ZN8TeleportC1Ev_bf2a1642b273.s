/* _ZN8TeleportC1Ev
 * Teleport::Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48333
 * Address: 0x0032f8d9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48333
 * Status: analysis listing
 */

0032f8d8 <_ZN8TeleportC1Ev>:
  32f8d8:	b530      	push	{r4, r5, lr}
  32f8da:	b083      	sub	sp, #12
  32f8dc:	4d11      	ldr	r5, [pc, #68]	(32f924 <_ZN8TeleportC1Ev+0x4c>)
  32f8de:	1c04      	adds	r4, r0, #0
  32f8e0:	f7ee fabc 	bl	31de5c <_ZN10CheckpointC2Ev>
  32f8e4:	4b10      	ldr	r3, [pc, #64]	(32f928 <_ZN8TeleportC1Ev+0x50>)
  32f8e6:	447d      	add	r5, pc
  32f8e8:	2260      	movs	r2, #96
  32f8ea:	58eb      	ldr	r3, [r5, r3]
  32f8ec:	2101      	movs	r1, #1
  32f8ee:	9401      	str	r4, [sp, #4]
  32f8f0:	3308      	adds	r3, #8
  32f8f2:	6023      	str	r3, [r4, #0]
  32f8f4:	2300      	movs	r3, #0
  32f8f6:	54a3      	strb	r3, [r4, r2]
  32f8f8:	6663      	str	r3, [r4, #100]
  32f8fa:	4b0c      	ldr	r3, [pc, #48]	(32f92c <_ZN8TeleportC1Ev+0x54>)
  32f8fc:	2261      	movs	r2, #97
  32f8fe:	54a1      	strb	r1, [r4, r2]
  32f900:	58eb      	ldr	r3, [r5, r3]
  32f902:	6858      	ldr	r0, [r3, #4]
  32f904:	689a      	ldr	r2, [r3, #8]
  32f906:	4290      	cmp	r0, r2
  32f908:	d006      	beq.n	32f918 <_ZN8TeleportC1Ev+0x40>
  32f90a:	6004      	str	r4, [r0, #0]
  32f90c:	685a      	ldr	r2, [r3, #4]
  32f90e:	3204      	adds	r2, #4
  32f910:	605a      	str	r2, [r3, #4]
  32f912:	b003      	add	sp, #12
  32f914:	1c20      	adds	r0, r4, #0
  32f916:	bd30      	pop	{r4, r5, pc}
  32f918:	a901      	add	r1, sp, #4
  32f91a:	2201      	movs	r2, #1
  32f91c:	2301      	movs	r3, #1
  32f91e:	f7ff ff51 	bl	32f7c4 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.2>
  32f922:	e7f6      	b.n	32f912 <_ZN8TeleportC1Ev+0x3a>
  32f924:	0034429e 	.word	0x0034429e
  32f928:	0000344c 	.word	0x0000344c
  32f92c:	00002c38 	.word	0x00002c38
