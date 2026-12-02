/* _ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE
 * CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68316
 * Address: 0x002de8f1  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68316
 * Status: analysis listing
 */

002de8f0 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE>:
  2de8f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2de8f2:	465f      	mov	r7, fp
  2de8f4:	4656      	mov	r6, sl
  2de8f6:	464d      	mov	r5, r9
  2de8f8:	4644      	mov	r4, r8
  2de8fa:	b4f0      	push	{r4, r5, r6, r7}
  2de8fc:	b087      	sub	sp, #28
  2de8fe:	9103      	str	r1, [sp, #12]
  2de900:	ab03      	add	r3, sp, #12
  2de902:	785a      	ldrb	r2, [r3, #1]
  2de904:	7819      	ldrb	r1, [r3, #0]
  2de906:	9202      	str	r2, [sp, #8]
  2de908:	468b      	mov	fp, r1
  2de90a:	7899      	ldrb	r1, [r3, #2]
  2de90c:	9101      	str	r1, [sp, #4]
  2de90e:	78db      	ldrb	r3, [r3, #3]
  2de910:	9300      	str	r3, [sp, #0]
  2de912:	4b48      	ldr	r3, [pc, #288]	(2dea34 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x144>)
  2de914:	58c1      	ldr	r1, [r0, r3]
  2de916:	2900      	cmp	r1, #0
  2de918:	d079      	beq.n	2dea0e <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x11e>
  2de91a:	680a      	ldr	r2, [r1, #0]
  2de91c:	23f8      	movs	r3, #248
  2de91e:	a805      	add	r0, sp, #20
  2de920:	58d3      	ldr	r3, [r2, r3]
  2de922:	4798      	blx	r3
  2de924:	9905      	ldr	r1, [sp, #20]
  2de926:	ae04      	add	r6, sp, #16
  2de928:	1c30      	adds	r0, r6, #0
  2de92a:	680b      	ldr	r3, [r1, #0]
  2de92c:	2200      	movs	r2, #0
  2de92e:	695b      	ldr	r3, [r3, #20]
  2de930:	4798      	blx	r3
  2de932:	9b04      	ldr	r3, [sp, #16]
  2de934:	689b      	ldr	r3, [r3, #8]
  2de936:	469a      	mov	sl, r3
  2de938:	2b00      	cmp	r3, #0
  2de93a:	d003      	beq.n	2de944 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x54>
  2de93c:	681b      	ldr	r3, [r3, #0]
  2de93e:	4652      	mov	r2, sl
  2de940:	3301      	adds	r3, #1
  2de942:	6013      	str	r3, [r2, #0]
  2de944:	4651      	mov	r1, sl
  2de946:	4652      	mov	r2, sl
  2de948:	690b      	ldr	r3, [r1, #16]
  2de94a:	3214      	adds	r2, #20
  2de94c:	2112      	movs	r1, #18
  2de94e:	4650      	mov	r0, sl
  2de950:	f14c f910 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2de954:	2105      	movs	r1, #5
  2de956:	4680      	mov	r8, r0
  2de958:	6800      	ldr	r0, [r0, #0]
  2de95a:	f14c fde9 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2de95e:	4642      	mov	r2, r8
  2de960:	6853      	ldr	r3, [r2, #4]
  2de962:	2500      	movs	r5, #0
  2de964:	18c0      	adds	r0, r0, r3
  2de966:	4681      	mov	r9, r0
  2de968:	e021      	b.n	2de9ae <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0xbe>
  2de96a:	6823      	ldr	r3, [r4, #0]
  2de96c:	3301      	adds	r3, #1
  2de96e:	6023      	str	r3, [r4, #0]
  2de970:	3b01      	subs	r3, #1
  2de972:	68a7      	ldr	r7, [r4, #8]
  2de974:	6023      	str	r3, [r4, #0]
  2de976:	2b00      	cmp	r3, #0
  2de978:	d105      	bne.n	2de986 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x96>
  2de97a:	1c20      	adds	r0, r4, #0
  2de97c:	f14c f8b6 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2de980:	1c20      	adds	r0, r4, #0
  2de982:	f7a2 fd4f 	bl	281424 <_ZdlPv>
  2de986:	42bd      	cmp	r5, r7
  2de988:	d217      	bcs.n	2de9ba <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0xca>
  2de98a:	4641      	mov	r1, r8
  2de98c:	89cb      	ldrh	r3, [r1, #14]
  2de98e:	466a      	mov	r2, sp
  2de990:	7812      	ldrb	r2, [r2, #0]
  2de992:	436b      	muls	r3, r5
  2de994:	4669      	mov	r1, sp
  2de996:	444b      	add	r3, r9
  2de998:	70da      	strb	r2, [r3, #3]
  2de99a:	1d0a      	adds	r2, r1, #4
  2de99c:	7811      	ldrb	r1, [r2, #0]
  2de99e:	466a      	mov	r2, sp
  2de9a0:	3501      	adds	r5, #1
  2de9a2:	7099      	strb	r1, [r3, #2]
  2de9a4:	2108      	movs	r1, #8
  2de9a6:	5c8a      	ldrb	r2, [r1, r2]
  2de9a8:	4659      	mov	r1, fp
  2de9aa:	7019      	strb	r1, [r3, #0]
  2de9ac:	705a      	strb	r2, [r3, #1]
  2de9ae:	6833      	ldr	r3, [r6, #0]
  2de9b0:	689c      	ldr	r4, [r3, #8]
  2de9b2:	2c00      	cmp	r4, #0
  2de9b4:	d1d9      	bne.n	2de96a <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x7a>
  2de9b6:	6823      	ldr	r3, [r4, #0]
  2de9b8:	e7da      	b.n	2de970 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x80>
  2de9ba:	464a      	mov	r2, r9
  2de9bc:	2a00      	cmp	r2, #0
  2de9be:	d010      	beq.n	2de9e2 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0xf2>
  2de9c0:	4643      	mov	r3, r8
  2de9c2:	681c      	ldr	r4, [r3, #0]
  2de9c4:	221f      	movs	r2, #31
  2de9c6:	7de3      	ldrb	r3, [r4, #23]
  2de9c8:	1c19      	adds	r1, r3, #0
  2de9ca:	4011      	ands	r1, r2
  2de9cc:	2901      	cmp	r1, #1
  2de9ce:	d825      	bhi.n	2dea1c <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x12c>
  2de9d0:	7da3      	ldrb	r3, [r4, #22]
  2de9d2:	0699      	lsls	r1, r3, #26
  2de9d4:	d503      	bpl.n	2de9de <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0xee>
  2de9d6:	6823      	ldr	r3, [r4, #0]
  2de9d8:	1c20      	adds	r0, r4, #0
  2de9da:	6a5b      	ldr	r3, [r3, #36]
  2de9dc:	4798      	blx	r3
  2de9de:	2300      	movs	r3, #0
  2de9e0:	75e3      	strb	r3, [r4, #23]
  2de9e2:	4652      	mov	r2, sl
  2de9e4:	6813      	ldr	r3, [r2, #0]
  2de9e6:	3b01      	subs	r3, #1
  2de9e8:	6013      	str	r3, [r2, #0]
  2de9ea:	2b00      	cmp	r3, #0
  2de9ec:	d105      	bne.n	2de9fa <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x10a>
  2de9ee:	4650      	mov	r0, sl
  2de9f0:	f14c f87c 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2de9f4:	4650      	mov	r0, sl
  2de9f6:	f7a2 fd15 	bl	281424 <_ZdlPv>
  2de9fa:	9804      	ldr	r0, [sp, #16]
  2de9fc:	2800      	cmp	r0, #0
  2de9fe:	d001      	beq.n	2dea04 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x114>
  2dea00:	f7a3 fb74 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dea04:	9805      	ldr	r0, [sp, #20]
  2dea06:	2800      	cmp	r0, #0
  2dea08:	d001      	beq.n	2dea0e <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x11e>
  2dea0a:	f7a3 fb6f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dea0e:	b007      	add	sp, #28
  2dea10:	bc3c      	pop	{r2, r3, r4, r5}
  2dea12:	4690      	mov	r8, r2
  2dea14:	4699      	mov	r9, r3
  2dea16:	46a2      	mov	sl, r4
  2dea18:	46ab      	mov	fp, r5
  2dea1a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dea1c:	4393      	bics	r3, r2
  2dea1e:	3901      	subs	r1, #1
  2dea20:	430b      	orrs	r3, r1
  2dea22:	75e3      	strb	r3, [r4, #23]
  2dea24:	4652      	mov	r2, sl
  2dea26:	6813      	ldr	r3, [r2, #0]
  2dea28:	3b01      	subs	r3, #1
  2dea2a:	6013      	str	r3, [r2, #0]
  2dea2c:	2b00      	cmp	r3, #0
  2dea2e:	d1e4      	bne.n	2de9fa <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0x10a>
  2dea30:	e7dd      	b.n	2de9ee <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE+0xfe>
  2dea32:	46c0      	nop			(mov r8, r8)
  2dea34:	00000564 	.word	0x00000564
