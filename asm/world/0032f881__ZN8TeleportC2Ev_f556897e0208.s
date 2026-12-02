/* _ZN8TeleportC2Ev
 * Teleport::Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60977
 * Address: 0x0032f881  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60977
 * Status: analysis listing
 */

0032f880 <_ZN8TeleportC2Ev>:
  32f880:	b530      	push	{r4, r5, lr}
  32f882:	b083      	sub	sp, #12
  32f884:	4d11      	ldr	r5, [pc, #68]	(32f8cc <_ZN8TeleportC2Ev+0x4c>)
  32f886:	1c04      	adds	r4, r0, #0
  32f888:	f7ee fae8 	bl	31de5c <_ZN10CheckpointC2Ev>
  32f88c:	4b10      	ldr	r3, [pc, #64]	(32f8d0 <_ZN8TeleportC2Ev+0x50>)
  32f88e:	447d      	add	r5, pc
  32f890:	2260      	movs	r2, #96
  32f892:	58eb      	ldr	r3, [r5, r3]
  32f894:	2101      	movs	r1, #1
  32f896:	9401      	str	r4, [sp, #4]
  32f898:	3308      	adds	r3, #8
  32f89a:	6023      	str	r3, [r4, #0]
  32f89c:	2300      	movs	r3, #0
  32f89e:	54a3      	strb	r3, [r4, r2]
  32f8a0:	6663      	str	r3, [r4, #100]
  32f8a2:	4b0c      	ldr	r3, [pc, #48]	(32f8d4 <_ZN8TeleportC2Ev+0x54>)
  32f8a4:	2261      	movs	r2, #97
  32f8a6:	54a1      	strb	r1, [r4, r2]
  32f8a8:	58eb      	ldr	r3, [r5, r3]
  32f8aa:	6858      	ldr	r0, [r3, #4]
  32f8ac:	689a      	ldr	r2, [r3, #8]
  32f8ae:	4290      	cmp	r0, r2
  32f8b0:	d006      	beq.n	32f8c0 <_ZN8TeleportC2Ev+0x40>
  32f8b2:	6004      	str	r4, [r0, #0]
  32f8b4:	685a      	ldr	r2, [r3, #4]
  32f8b6:	3204      	adds	r2, #4
  32f8b8:	605a      	str	r2, [r3, #4]
  32f8ba:	b003      	add	sp, #12
  32f8bc:	1c20      	adds	r0, r4, #0
  32f8be:	bd30      	pop	{r4, r5, pc}
  32f8c0:	a901      	add	r1, sp, #4
  32f8c2:	2201      	movs	r2, #1
  32f8c4:	2301      	movs	r3, #1
  32f8c6:	f7ff ff7d 	bl	32f7c4 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.2>
  32f8ca:	e7f6      	b.n	32f8ba <_ZN8TeleportC2Ev+0x3a>
  32f8cc:	003442f6 	.word	0x003442f6
  32f8d0:	0000344c 	.word	0x0000344c
  32f8d4:	00002c38 	.word	0x00002c38
