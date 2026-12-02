/* _ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE
 * GS3DStuff::draw3DLineBuffered(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63527
 * Address: 0x0029275d  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63527
 * Status: analysis listing
 */

0029275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>:
  29275c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29275e:	4c41      	ldr	r4, [pc, #260]	(292864 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x108>)
  292760:	4f41      	ldr	r7, [pc, #260]	(292868 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x10c>)
  292762:	b085      	sub	sp, #20
  292764:	447c      	add	r4, pc
  292766:	59e5      	ldr	r5, [r4, r7]
  292768:	9201      	str	r2, [sp, #4]
  29276a:	1c03      	adds	r3, r0, #0
  29276c:	68aa      	ldr	r2, [r5, #8]
  29276e:	6868      	ldr	r0, [r5, #4]
  292770:	1c0e      	adds	r6, r1, #0
  292772:	4290      	cmp	r0, r2
  292774:	d054      	beq.n	292820 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xc4>
  292776:	681a      	ldr	r2, [r3, #0]
  292778:	6002      	str	r2, [r0, #0]
  29277a:	685a      	ldr	r2, [r3, #4]
  29277c:	689b      	ldr	r3, [r3, #8]
  29277e:	6042      	str	r2, [r0, #4]
  292780:	6083      	str	r3, [r0, #8]
  292782:	6868      	ldr	r0, [r5, #4]
  292784:	300c      	adds	r0, #12
  292786:	6068      	str	r0, [r5, #4]
  292788:	59e3      	ldr	r3, [r4, r7]
  29278a:	689a      	ldr	r2, [r3, #8]
  29278c:	4282      	cmp	r2, r0
  29278e:	d04e      	beq.n	29282e <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xd2>
  292790:	6832      	ldr	r2, [r6, #0]
  292792:	6002      	str	r2, [r0, #0]
  292794:	6872      	ldr	r2, [r6, #4]
  292796:	6042      	str	r2, [r0, #4]
  292798:	68b2      	ldr	r2, [r6, #8]
  29279a:	6082      	str	r2, [r0, #8]
  29279c:	685a      	ldr	r2, [r3, #4]
  29279e:	320c      	adds	r2, #12
  2927a0:	605a      	str	r2, [r3, #4]
  2927a2:	4e32      	ldr	r6, [pc, #200]	(29286c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x110>)
  2927a4:	59a5      	ldr	r5, [r4, r6]
  2927a6:	6868      	ldr	r0, [r5, #4]
  2927a8:	68ab      	ldr	r3, [r5, #8]
  2927aa:	4298      	cmp	r0, r3
  2927ac:	d045      	beq.n	29283a <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xde>
  2927ae:	af01      	add	r7, sp, #4
  2927b0:	1c39      	adds	r1, r7, #0
  2927b2:	2204      	movs	r2, #4
  2927b4:	f7ec ea7a 	blx	27ecac <_stack+0x1fecac>
  2927b8:	6868      	ldr	r0, [r5, #4]
  2927ba:	3004      	adds	r0, #4
  2927bc:	6068      	str	r0, [r5, #4]
  2927be:	59a5      	ldr	r5, [r4, r6]
  2927c0:	68ab      	ldr	r3, [r5, #8]
  2927c2:	4298      	cmp	r0, r3
  2927c4:	d041      	beq.n	29284a <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xee>
  2927c6:	1c39      	adds	r1, r7, #0
  2927c8:	2204      	movs	r2, #4
  2927ca:	f7ec ea70 	blx	27ecac <_stack+0x1fecac>
  2927ce:	686b      	ldr	r3, [r5, #4]
  2927d0:	3304      	adds	r3, #4
  2927d2:	606b      	str	r3, [r5, #4]
  2927d4:	4e26      	ldr	r6, [pc, #152]	(292870 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x114>)
  2927d6:	4669      	mov	r1, sp
  2927d8:	310e      	adds	r1, #14
  2927da:	59a5      	ldr	r5, [r4, r6]
  2927dc:	6868      	ldr	r0, [r5, #4]
  2927de:	682b      	ldr	r3, [r5, #0]
  2927e0:	68aa      	ldr	r2, [r5, #8]
  2927e2:	1ac3      	subs	r3, r0, r3
  2927e4:	03db      	lsls	r3, r3, #15
  2927e6:	0c1b      	lsrs	r3, r3, #16
  2927e8:	800b      	strh	r3, [r1, #0]
  2927ea:	4290      	cmp	r0, r2
  2927ec:	d033      	beq.n	292856 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xfa>
  2927ee:	8003      	strh	r3, [r0, #0]
  2927f0:	6868      	ldr	r0, [r5, #4]
  2927f2:	3002      	adds	r0, #2
  2927f4:	6068      	str	r0, [r5, #4]
  2927f6:	59a3      	ldr	r3, [r4, r6]
  2927f8:	a903      	add	r1, sp, #12
  2927fa:	681a      	ldr	r2, [r3, #0]
  2927fc:	689c      	ldr	r4, [r3, #8]
  2927fe:	1a82      	subs	r2, r0, r2
  292800:	03d2      	lsls	r2, r2, #15
  292802:	0c12      	lsrs	r2, r2, #16
  292804:	800a      	strh	r2, [r1, #0]
  292806:	42a0      	cmp	r0, r4
  292808:	d005      	beq.n	292816 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xba>
  29280a:	8002      	strh	r2, [r0, #0]
  29280c:	685a      	ldr	r2, [r3, #4]
  29280e:	3202      	adds	r2, #2
  292810:	605a      	str	r2, [r3, #4]
  292812:	b005      	add	sp, #20
  292814:	bdf0      	pop	{r4, r5, r6, r7, pc}
  292816:	2201      	movs	r2, #1
  292818:	2301      	movs	r3, #1
  29281a:	f7ff ff3b 	bl	292694 <_ZNSt6vectorIt13GameAllocatorItEE18_M_insert_overflowEPtRKtRKSt11__true_typejb.clone.27>
  29281e:	e7f8      	b.n	292812 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0xb6>
  292820:	1c19      	adds	r1, r3, #0
  292822:	2201      	movs	r2, #1
  292824:	2301      	movs	r3, #1
  292826:	f7fe fe77 	bl	291518 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.22>
  29282a:	6868      	ldr	r0, [r5, #4]
  29282c:	e7ac      	b.n	292788 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x2c>
  29282e:	1c31      	adds	r1, r6, #0
  292830:	2201      	movs	r2, #1
  292832:	2301      	movs	r3, #1
  292834:	f7fe fe70 	bl	291518 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.22>
  292838:	e7b3      	b.n	2927a2 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x46>
  29283a:	af01      	add	r7, sp, #4
  29283c:	1c39      	adds	r1, r7, #0
  29283e:	2201      	movs	r2, #1
  292840:	2301      	movs	r3, #1
  292842:	f7fe ff75 	bl	291730 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE22_M_insert_overflow_auxEPS2_RKS2_RKSt12__false_typejb.clone.28>
  292846:	6868      	ldr	r0, [r5, #4]
  292848:	e7b9      	b.n	2927be <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x62>
  29284a:	1c39      	adds	r1, r7, #0
  29284c:	2201      	movs	r2, #1
  29284e:	2301      	movs	r3, #1
  292850:	f7fe ff6e 	bl	291730 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE22_M_insert_overflow_auxEPS2_RKS2_RKSt12__false_typejb.clone.28>
  292854:	e7be      	b.n	2927d4 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x78>
  292856:	2201      	movs	r2, #1
  292858:	2301      	movs	r3, #1
  29285a:	f7ff ff1b 	bl	292694 <_ZNSt6vectorIt13GameAllocatorItEE18_M_insert_overflowEPtRKtRKSt11__true_typejb.clone.27>
  29285e:	6868      	ldr	r0, [r5, #4]
  292860:	e7c9      	b.n	2927f6 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x9a>
  292862:	46c0      	nop			(mov r8, r8)
  292864:	003e1420 	.word	0x003e1420
  292868:	00000fe0 	.word	0x00000fe0
  29286c:	000017ac 	.word	0x000017ac
  292870:	00000b4c 	.word	0x00000b4c
