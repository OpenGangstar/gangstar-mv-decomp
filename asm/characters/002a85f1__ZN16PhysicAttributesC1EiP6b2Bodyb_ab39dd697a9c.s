/* _ZN16PhysicAttributesC1EiP6b2Bodyb
 * PhysicAttributes::PhysicAttributes(int, b2Body*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49377
 * Address: 0x002a85f1  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49377
 * Status: analysis listing
 */

002a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>:
  2a85f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a85f2:	4657      	mov	r7, sl
  2a85f4:	464e      	mov	r6, r9
  2a85f6:	4645      	mov	r5, r8
  2a85f8:	b4e0      	push	{r5, r6, r7}
  2a85fa:	4692      	mov	sl, r2
  2a85fc:	4699      	mov	r9, r3
  2a85fe:	2200      	movs	r2, #0
  2a8600:	2300      	movs	r3, #0
  2a8602:	6083      	str	r3, [r0, #8]
  2a8604:	6143      	str	r3, [r0, #20]
  2a8606:	6183      	str	r3, [r0, #24]
  2a8608:	61c3      	str	r3, [r0, #28]
  2a860a:	6202      	str	r2, [r0, #32]
  2a860c:	6242      	str	r2, [r0, #36]
  2a860e:	6282      	str	r2, [r0, #40]
  2a8610:	63c2      	str	r2, [r0, #60]
  2a8612:	6402      	str	r2, [r0, #64]
  2a8614:	6442      	str	r2, [r0, #68]
  2a8616:	6483      	str	r3, [r0, #72]
  2a8618:	64c3      	str	r3, [r0, #76]
  2a861a:	6503      	str	r3, [r0, #80]
  2a861c:	1c06      	adds	r6, r0, #0
  2a861e:	201a      	movs	r0, #26
  2a8620:	4348      	muls	r0, r1
  2a8622:	4f23      	ldr	r7, [pc, #140]	(2a86b0 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xc0>)
  2a8624:	1c0c      	adds	r4, r1, #0
  2a8626:	6371      	str	r1, [r6, #52]
  2a8628:	4922      	ldr	r1, [pc, #136]	(2a86b4 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xc4>)
  2a862a:	447f      	add	r7, pc
  2a862c:	3001      	adds	r0, #1
  2a862e:	2302      	movs	r3, #2
  2a8630:	00c0      	lsls	r0, r0, #3
  2a8632:	1879      	adds	r1, r7, r1
  2a8634:	4a20      	ldr	r2, [pc, #128]	(2a86b8 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xc8>)
  2a8636:	f7d8 ff73 	bl	281520 <_Z11CustomAllocjPKcii>
  2a863a:	23d0      	movs	r3, #208
  2a863c:	6003      	str	r3, [r0, #0]
  2a863e:	6044      	str	r4, [r0, #4]
  2a8640:	3008      	adds	r0, #8
  2a8642:	4680      	mov	r8, r0
  2a8644:	3c01      	subs	r4, #1
  2a8646:	d306      	bcc.n	2a8656 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x66>
  2a8648:	1c05      	adds	r5, r0, #0
  2a864a:	1c28      	adds	r0, r5, #0
  2a864c:	f7fc fda8 	bl	2a51a0 <_ZN10PhysicInfoC1Ev>
  2a8650:	35d0      	adds	r5, #208
  2a8652:	3c01      	subs	r4, #1
  2a8654:	d2f9      	bcs.n	2a864a <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x5a>
  2a8656:	4643      	mov	r3, r8
  2a8658:	6333      	str	r3, [r6, #48]
  2a865a:	2300      	movs	r3, #0
  2a865c:	6573      	str	r3, [r6, #84]
  2a865e:	2300      	movs	r3, #0
  2a8660:	64b3      	str	r3, [r6, #72]
  2a8662:	64f3      	str	r3, [r6, #76]
  2a8664:	6533      	str	r3, [r6, #80]
  2a8666:	4653      	mov	r3, sl
  2a8668:	6073      	str	r3, [r6, #4]
  2a866a:	464b      	mov	r3, r9
  2a866c:	2b00      	cmp	r3, #0
  2a866e:	d00c      	beq.n	2a868a <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x9a>
  2a8670:	4a12      	ldr	r2, [pc, #72]	(2a86bc <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xcc>)
  2a8672:	2300      	movs	r3, #0
  2a8674:	58b9      	ldr	r1, [r7, r2]
  2a8676:	e002      	b.n	2a867e <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x8e>
  2a8678:	3301      	adds	r3, #1
  2a867a:	2b32      	cmp	r3, #50
  2a867c:	d005      	beq.n	2a868a <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x9a>
  2a867e:	5cca      	ldrb	r2, [r1, r3]
  2a8680:	2a00      	cmp	r2, #0
  2a8682:	d1f9      	bne.n	2a8678 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0x88>
  2a8684:	2201      	movs	r2, #1
  2a8686:	6033      	str	r3, [r6, #0]
  2a8688:	54ca      	strb	r2, [r1, r3]
  2a868a:	4b0d      	ldr	r3, [pc, #52]	(2a86c0 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xd0>)
  2a868c:	2200      	movs	r2, #0
  2a868e:	1c30      	adds	r0, r6, #0
  2a8690:	60f3      	str	r3, [r6, #12]
  2a8692:	4b0c      	ldr	r3, [pc, #48]	(2a86c4 <_ZN16PhysicAttributesC1EiP6b2Bodyb+0xd4>)
  2a8694:	6133      	str	r3, [r6, #16]
  2a8696:	2300      	movs	r3, #0
  2a8698:	6173      	str	r3, [r6, #20]
  2a869a:	61b3      	str	r3, [r6, #24]
  2a869c:	23fe      	movs	r3, #254
  2a869e:	059b      	lsls	r3, r3, #22
  2a86a0:	61f3      	str	r3, [r6, #28]
  2a86a2:	232c      	movs	r3, #44
  2a86a4:	54f2      	strb	r2, [r6, r3]
  2a86a6:	bc1c      	pop	{r2, r3, r4}
  2a86a8:	4690      	mov	r8, r2
  2a86aa:	4699      	mov	r9, r3
  2a86ac:	46a2      	mov	sl, r4
  2a86ae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a86b0:	003cb55a 	.word	0x003cb55a
  2a86b4:	fff459bc 	.word	0xfff459bc
  2a86b8:	00000797 	.word	0x00000797
  2a86bc:	00002d00 	.word	0x00002d00
  2a86c0:	c97423f0 	.word	0xc97423f0
  2a86c4:	497423f0 	.word	0x497423f0
