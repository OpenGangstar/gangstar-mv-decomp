/* _ZN21CustomSkyBoxSceneNode13setNightStateEb
 * CustomSkyBoxSceneNode::setNightState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60501
 * Address: 0x002df745  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60501
 * Status: analysis listing
 */

002df744 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>:
  2df744:	b5f0      	push	{r4, r5, r6, r7, lr}
  2df746:	465f      	mov	r7, fp
  2df748:	4656      	mov	r6, sl
  2df74a:	464d      	mov	r5, r9
  2df74c:	4644      	mov	r4, r8
  2df74e:	b4f0      	push	{r4, r5, r6, r7}
  2df750:	4b5b      	ldr	r3, [pc, #364]	(2df8c0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x17c>)
  2df752:	b087      	sub	sp, #28
  2df754:	1c07      	adds	r7, r0, #0
  2df756:	58c3      	ldr	r3, [r0, r3]
  2df758:	1c0c      	adds	r4, r1, #0
  2df75a:	2b00      	cmp	r3, #0
  2df75c:	d100      	bne.n	2df760 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x1c>
  2df75e:	e09a      	b.n	2df896 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x152>
  2df760:	23ae      	movs	r3, #174
  2df762:	00db      	lsls	r3, r3, #3
  2df764:	5cc2      	ldrb	r2, [r0, r3]
  2df766:	42a2      	cmp	r2, r4
  2df768:	d100      	bne.n	2df76c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x28>
  2df76a:	e094      	b.n	2df896 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x152>
  2df76c:	54f9      	strb	r1, [r7, r3]
  2df76e:	f7a2 fe55 	bl	28241c <_Z14GetVideoDriverv>
  2df772:	9002      	str	r0, [sp, #8]
  2df774:	2c00      	cmp	r4, #0
  2df776:	d000      	beq.n	2df77a <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x36>
  2df778:	e094      	b.n	2df8a4 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x160>
  2df77a:	2100      	movs	r1, #0
  2df77c:	9101      	str	r1, [sp, #4]
  2df77e:	9902      	ldr	r1, [sp, #8]
  2df780:	2388      	movs	r3, #136
  2df782:	ae04      	add	r6, sp, #16
  2df784:	58cb      	ldr	r3, [r1, r3]
  2df786:	1c08      	adds	r0, r1, #0
  2df788:	06db      	lsls	r3, r3, #27
  2df78a:	0fdb      	lsrs	r3, r3, #31
  2df78c:	9303      	str	r3, [sp, #12]
  2df78e:	680a      	ldr	r2, [r1, #0]
  2df790:	2380      	movs	r3, #128
  2df792:	2110      	movs	r1, #16
  2df794:	58d3      	ldr	r3, [r2, r3]
  2df796:	2200      	movs	r2, #0
  2df798:	4798      	blx	r3
  2df79a:	4b49      	ldr	r3, [pc, #292]	(2df8c0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x17c>)
  2df79c:	a805      	add	r0, sp, #20
  2df79e:	58f9      	ldr	r1, [r7, r3]
  2df7a0:	23f8      	movs	r3, #248
  2df7a2:	680a      	ldr	r2, [r1, #0]
  2df7a4:	58d3      	ldr	r3, [r2, r3]
  2df7a6:	4798      	blx	r3
  2df7a8:	9905      	ldr	r1, [sp, #20]
  2df7aa:	1c30      	adds	r0, r6, #0
  2df7ac:	2200      	movs	r2, #0
  2df7ae:	680b      	ldr	r3, [r1, #0]
  2df7b0:	695b      	ldr	r3, [r3, #20]
  2df7b2:	4798      	blx	r3
  2df7b4:	9b04      	ldr	r3, [sp, #16]
  2df7b6:	689b      	ldr	r3, [r3, #8]
  2df7b8:	469b      	mov	fp, r3
  2df7ba:	2b00      	cmp	r3, #0
  2df7bc:	d003      	beq.n	2df7c6 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x82>
  2df7be:	681b      	ldr	r3, [r3, #0]
  2df7c0:	465a      	mov	r2, fp
  2df7c2:	3301      	adds	r3, #1
  2df7c4:	6013      	str	r3, [r2, #0]
  2df7c6:	4659      	mov	r1, fp
  2df7c8:	465a      	mov	r2, fp
  2df7ca:	690b      	ldr	r3, [r1, #16]
  2df7cc:	3214      	adds	r2, #20
  2df7ce:	2101      	movs	r1, #1
  2df7d0:	4658      	mov	r0, fp
  2df7d2:	f14b f9cf 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2df7d6:	2105      	movs	r1, #5
  2df7d8:	4681      	mov	r9, r0
  2df7da:	6800      	ldr	r0, [r0, #0]
  2df7dc:	f14b fea8 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2df7e0:	464a      	mov	r2, r9
  2df7e2:	6853      	ldr	r3, [r2, #4]
  2df7e4:	2500      	movs	r5, #0
  2df7e6:	18c3      	adds	r3, r0, r3
  2df7e8:	9300      	str	r3, [sp, #0]
  2df7ea:	4b36      	ldr	r3, [pc, #216]	(2df8c4 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x180>)
  2df7ec:	469a      	mov	sl, r3
  2df7ee:	e01f      	b.n	2df830 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xec>
  2df7f0:	6823      	ldr	r3, [r4, #0]
  2df7f2:	3301      	adds	r3, #1
  2df7f4:	6023      	str	r3, [r4, #0]
  2df7f6:	68a1      	ldr	r1, [r4, #8]
  2df7f8:	3b01      	subs	r3, #1
  2df7fa:	6023      	str	r3, [r4, #0]
  2df7fc:	4688      	mov	r8, r1
  2df7fe:	2b00      	cmp	r3, #0
  2df800:	d105      	bne.n	2df80e <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xca>
  2df802:	1c20      	adds	r0, r4, #0
  2df804:	f14b f972 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df808:	1c20      	adds	r0, r4, #0
  2df80a:	f7a1 fe0b 	bl	281424 <_ZdlPv>
  2df80e:	4545      	cmp	r5, r8
  2df810:	d214      	bcs.n	2df83c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xf8>
  2df812:	4649      	mov	r1, r9
  2df814:	89cc      	ldrh	r4, [r1, #14]
  2df816:	9a00      	ldr	r2, [sp, #0]
  2df818:	4653      	mov	r3, sl
  2df81a:	436c      	muls	r4, r5
  2df81c:	9801      	ldr	r0, [sp, #4]
  2df81e:	1914      	adds	r4, r2, r4
  2df820:	58fa      	ldr	r2, [r7, r3]
  2df822:	00eb      	lsls	r3, r5, #3
  2df824:	3501      	adds	r5, #1
  2df826:	18d3      	adds	r3, r2, r3
  2df828:	6859      	ldr	r1, [r3, #4]
  2df82a:	f79f ebd8 	blx	27efdc <_stack+0x1fefdc>
  2df82e:	6060      	str	r0, [r4, #4]
  2df830:	6833      	ldr	r3, [r6, #0]
  2df832:	689c      	ldr	r4, [r3, #8]
  2df834:	2c00      	cmp	r4, #0
  2df836:	d1db      	bne.n	2df7f0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xac>
  2df838:	6823      	ldr	r3, [r4, #0]
  2df83a:	e7dc      	b.n	2df7f6 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xb2>
  2df83c:	9b02      	ldr	r3, [sp, #8]
  2df83e:	2110      	movs	r1, #16
  2df840:	9802      	ldr	r0, [sp, #8]
  2df842:	681a      	ldr	r2, [r3, #0]
  2df844:	2380      	movs	r3, #128
  2df846:	58d3      	ldr	r3, [r2, r3]
  2df848:	9a03      	ldr	r2, [sp, #12]
  2df84a:	4798      	blx	r3
  2df84c:	9900      	ldr	r1, [sp, #0]
  2df84e:	2900      	cmp	r1, #0
  2df850:	d00b      	beq.n	2df86a <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x126>
  2df852:	464a      	mov	r2, r9
  2df854:	6814      	ldr	r4, [r2, #0]
  2df856:	221f      	movs	r2, #31
  2df858:	7de3      	ldrb	r3, [r4, #23]
  2df85a:	1c19      	adds	r1, r3, #0
  2df85c:	4011      	ands	r1, r2
  2df85e:	2901      	cmp	r1, #1
  2df860:	d923      	bls.n	2df8aa <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x166>
  2df862:	3901      	subs	r1, #1
  2df864:	4393      	bics	r3, r2
  2df866:	430b      	orrs	r3, r1
  2df868:	75e3      	strb	r3, [r4, #23]
  2df86a:	465a      	mov	r2, fp
  2df86c:	6813      	ldr	r3, [r2, #0]
  2df86e:	3b01      	subs	r3, #1
  2df870:	6013      	str	r3, [r2, #0]
  2df872:	2b00      	cmp	r3, #0
  2df874:	d105      	bne.n	2df882 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x13e>
  2df876:	4658      	mov	r0, fp
  2df878:	f14b f938 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df87c:	4658      	mov	r0, fp
  2df87e:	f7a1 fdd1 	bl	281424 <_ZdlPv>
  2df882:	9804      	ldr	r0, [sp, #16]
  2df884:	2800      	cmp	r0, #0
  2df886:	d001      	beq.n	2df88c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x148>
  2df888:	f7a2 fc30 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df88c:	9805      	ldr	r0, [sp, #20]
  2df88e:	2800      	cmp	r0, #0
  2df890:	d001      	beq.n	2df896 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x152>
  2df892:	f7a2 fc2b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df896:	b007      	add	sp, #28
  2df898:	bc3c      	pop	{r2, r3, r4, r5}
  2df89a:	4690      	mov	r8, r2
  2df89c:	4699      	mov	r9, r3
  2df89e:	46a2      	mov	sl, r4
  2df8a0:	46ab      	mov	fp, r5
  2df8a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2df8a4:	4a08      	ldr	r2, [pc, #32]	(2df8c8 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x184>)
  2df8a6:	9201      	str	r2, [sp, #4]
  2df8a8:	e769      	b.n	2df77e <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x3a>
  2df8aa:	7da3      	ldrb	r3, [r4, #22]
  2df8ac:	0699      	lsls	r1, r3, #26
  2df8ae:	d402      	bmi.n	2df8b6 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x172>
  2df8b0:	2300      	movs	r3, #0
  2df8b2:	75e3      	strb	r3, [r4, #23]
  2df8b4:	e7d9      	b.n	2df86a <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x126>
  2df8b6:	6823      	ldr	r3, [r4, #0]
  2df8b8:	1c20      	adds	r0, r4, #0
  2df8ba:	6a5b      	ldr	r3, [r3, #36]
  2df8bc:	4798      	blx	r3
  2df8be:	e7f7      	b.n	2df8b0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x16c>
  2df8c0:	00000564 	.word	0x00000564
  2df8c4:	00000534 	.word	0x00000534
  2df8c8:	be800000 	.word	0xbe800000
