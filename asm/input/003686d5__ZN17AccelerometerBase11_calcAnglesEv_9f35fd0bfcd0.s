/* _ZN17AccelerometerBase11_calcAnglesEv
 * AccelerometerBase::_calcAngles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68833
 * Address: 0x003686d5  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68833
 * Status: analysis listing
 */

003686d4 <_ZN17AccelerometerBase11_calcAnglesEv>:
  3686d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3686d6:	4647      	mov	r7, r8
  3686d8:	b480      	push	{r7}
  3686da:	4d38      	ldr	r5, [pc, #224]	(3687bc <_ZN17AccelerometerBase11_calcAnglesEv+0xe8>)
  3686dc:	6b87      	ldr	r7, [r0, #56]
  3686de:	4e38      	ldr	r6, [pc, #224]	(3687c0 <_ZN17AccelerometerBase11_calcAnglesEv+0xec>)
  3686e0:	447d      	add	r5, pc
  3686e2:	6842      	ldr	r2, [r0, #4]
  3686e4:	1c04      	adds	r4, r0, #0
  3686e6:	6347      	str	r7, [r0, #52]
  3686e8:	59ab      	ldr	r3, [r5, r6]
  3686ea:	4836      	ldr	r0, [pc, #216]	(3687c4 <_ZN17AccelerometerBase11_calcAnglesEv+0xf0>)
  3686ec:	4690      	mov	r8, r2
  3686ee:	6819      	ldr	r1, [r3, #0]
  3686f0:	4010      	ands	r0, r2
  3686f2:	f716 ea76 	blx	27ebe0 <_stack+0x1febe0>
  3686f6:	2800      	cmp	r0, #0
  3686f8:	d053      	beq.n	3687a2 <_ZN17AccelerometerBase11_calcAnglesEv+0xce>
  3686fa:	1c38      	adds	r0, r7, #0
  3686fc:	2100      	movs	r1, #0
  3686fe:	f716 e89c 	blx	27e838 <_stack+0x1fe838>
  368702:	2800      	cmp	r0, #0
  368704:	d032      	beq.n	36876c <_ZN17AccelerometerBase11_calcAnglesEv+0x98>
  368706:	4b30      	ldr	r3, [pc, #192]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  368708:	58eb      	ldr	r3, [r5, r3]
  36870a:	681b      	ldr	r3, [r3, #0]
  36870c:	63a3      	str	r3, [r4, #56]
  36870e:	68a3      	ldr	r3, [r4, #8]
  368710:	482c      	ldr	r0, [pc, #176]	(3687c4 <_ZN17AccelerometerBase11_calcAnglesEv+0xf0>)
  368712:	6c27      	ldr	r7, [r4, #64]
  368714:	4698      	mov	r8, r3
  368716:	4018      	ands	r0, r3
  368718:	59ab      	ldr	r3, [r5, r6]
  36871a:	63e7      	str	r7, [r4, #60]
  36871c:	6819      	ldr	r1, [r3, #0]
  36871e:	f716 ea60 	blx	27ebe0 <_stack+0x1febe0>
  368722:	2800      	cmp	r0, #0
  368724:	d037      	beq.n	368796 <_ZN17AccelerometerBase11_calcAnglesEv+0xc2>
  368726:	1c38      	adds	r0, r7, #0
  368728:	2100      	movs	r1, #0
  36872a:	f716 e886 	blx	27e838 <_stack+0x1fe838>
  36872e:	2800      	cmp	r0, #0
  368730:	d02a      	beq.n	368788 <_ZN17AccelerometerBase11_calcAnglesEv+0xb4>
  368732:	4b25      	ldr	r3, [pc, #148]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  368734:	58eb      	ldr	r3, [r5, r3]
  368736:	681b      	ldr	r3, [r3, #0]
  368738:	6423      	str	r3, [r4, #64]
  36873a:	68e3      	ldr	r3, [r4, #12]
  36873c:	4821      	ldr	r0, [pc, #132]	(3687c4 <_ZN17AccelerometerBase11_calcAnglesEv+0xf0>)
  36873e:	6ba7      	ldr	r7, [r4, #56]
  368740:	4698      	mov	r8, r3
  368742:	4018      	ands	r0, r3
  368744:	59ab      	ldr	r3, [r5, r6]
  368746:	6467      	str	r7, [r4, #68]
  368748:	6819      	ldr	r1, [r3, #0]
  36874a:	f716 ea4a 	blx	27ebe0 <_stack+0x1febe0>
  36874e:	2800      	cmp	r0, #0
  368750:	d02d      	beq.n	3687ae <_ZN17AccelerometerBase11_calcAnglesEv+0xda>
  368752:	1c38      	adds	r0, r7, #0
  368754:	2100      	movs	r1, #0
  368756:	f716 e870 	blx	27e838 <_stack+0x1fe838>
  36875a:	2800      	cmp	r0, #0
  36875c:	d00d      	beq.n	36877a <_ZN17AccelerometerBase11_calcAnglesEv+0xa6>
  36875e:	4b1a      	ldr	r3, [pc, #104]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  368760:	58eb      	ldr	r3, [r5, r3]
  368762:	681b      	ldr	r3, [r3, #0]
  368764:	64a3      	str	r3, [r4, #72]
  368766:	bc04      	pop	{r2}
  368768:	4690      	mov	r8, r2
  36876a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36876c:	4b16      	ldr	r3, [pc, #88]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  36876e:	2280      	movs	r2, #128
  368770:	0612      	lsls	r2, r2, #24
  368772:	58eb      	ldr	r3, [r5, r3]
  368774:	681b      	ldr	r3, [r3, #0]
  368776:	189b      	adds	r3, r3, r2
  368778:	e7c8      	b.n	36870c <_ZN17AccelerometerBase11_calcAnglesEv+0x38>
  36877a:	4b13      	ldr	r3, [pc, #76]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  36877c:	2280      	movs	r2, #128
  36877e:	0612      	lsls	r2, r2, #24
  368780:	58eb      	ldr	r3, [r5, r3]
  368782:	681b      	ldr	r3, [r3, #0]
  368784:	189b      	adds	r3, r3, r2
  368786:	e7ed      	b.n	368764 <_ZN17AccelerometerBase11_calcAnglesEv+0x90>
  368788:	4b0f      	ldr	r3, [pc, #60]	(3687c8 <_ZN17AccelerometerBase11_calcAnglesEv+0xf4>)
  36878a:	2280      	movs	r2, #128
  36878c:	0612      	lsls	r2, r2, #24
  36878e:	58eb      	ldr	r3, [r5, r3]
  368790:	681b      	ldr	r3, [r3, #0]
  368792:	189b      	adds	r3, r3, r2
  368794:	e7d0      	b.n	368738 <_ZN17AccelerometerBase11_calcAnglesEv+0x64>
  368796:	68e0      	ldr	r0, [r4, #12]
  368798:	4641      	mov	r1, r8
  36879a:	f715 ee3e 	blx	27e418 <_stack+0x1fe418>
  36879e:	6420      	str	r0, [r4, #64]
  3687a0:	e7cb      	b.n	36873a <_ZN17AccelerometerBase11_calcAnglesEv+0x66>
  3687a2:	68a0      	ldr	r0, [r4, #8]
  3687a4:	4641      	mov	r1, r8
  3687a6:	f715 ee38 	blx	27e418 <_stack+0x1fe418>
  3687aa:	63a0      	str	r0, [r4, #56]
  3687ac:	e7af      	b.n	36870e <_ZN17AccelerometerBase11_calcAnglesEv+0x3a>
  3687ae:	6860      	ldr	r0, [r4, #4]
  3687b0:	4641      	mov	r1, r8
  3687b2:	f715 ee32 	blx	27e418 <_stack+0x1fe418>
  3687b6:	64a0      	str	r0, [r4, #72]
  3687b8:	e7d5      	b.n	368766 <_ZN17AccelerometerBase11_calcAnglesEv+0x92>
  3687ba:	46c0      	nop			(mov r8, r8)
  3687bc:	0030b4a4 	.word	0x0030b4a4
  3687c0:	00001508 	.word	0x00001508
  3687c4:	7fffffff 	.word	0x7fffffff
  3687c8:	00001dd8 	.word	0x00001dd8
