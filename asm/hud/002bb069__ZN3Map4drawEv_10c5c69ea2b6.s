/* _ZN3Map4drawEv
 * Map::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71792
 * Address: 0x002bb069  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71792
 * Status: analysis listing
 */

002bb068 <_ZN3Map4drawEv>:
  2bb068:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bb06a:	465f      	mov	r7, fp
  2bb06c:	4656      	mov	r6, sl
  2bb06e:	464d      	mov	r5, r9
  2bb070:	4644      	mov	r4, r8
  2bb072:	b4f0      	push	{r4, r5, r6, r7}
  2bb074:	b0a7      	sub	sp, #156
  2bb076:	1c04      	adds	r4, r0, #0
  2bb078:	f7c7 f9c6 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bb07c:	2300      	movs	r3, #0
  2bb07e:	a925      	add	r1, sp, #148
  2bb080:	aa24      	add	r2, sp, #144
  2bb082:	9325      	str	r3, [sp, #148]
  2bb084:	9324      	str	r3, [sp, #144]
  2bb086:	f7c8 fb2f 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2bb08a:	f7c7 f9bd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bb08e:	6922      	ldr	r2, [r4, #16]
  2bb090:	6861      	ldr	r1, [r4, #4]
  2bb092:	68e3      	ldr	r3, [r4, #12]
  2bb094:	ae22      	add	r6, sp, #136
  2bb096:	6072      	str	r2, [r6, #4]
  2bb098:	20fe      	movs	r0, #254
  2bb09a:	468b      	mov	fp, r1
  2bb09c:	0580      	lsls	r0, r0, #22
  2bb09e:	68a1      	ldr	r1, [r4, #8]
  2bb0a0:	4690      	mov	r8, r2
  2bb0a2:	4699      	mov	r9, r3
  2bb0a4:	9322      	str	r3, [sp, #136]
  2bb0a6:	f7c3 ebfe 	blx	27e8a4 <_stack+0x1fe8a4>
  2bb0aa:	4641      	mov	r1, r8
  2bb0ac:	1c05      	adds	r5, r0, #0
  2bb0ae:	f7c4 e86e 	blx	27f18c <_stack+0x1ff18c>
  2bb0b2:	a920      	add	r1, sp, #128
  2bb0b4:	4688      	mov	r8, r1
  2bb0b6:	4682      	mov	sl, r0
  2bb0b8:	1c29      	adds	r1, r5, #0
  2bb0ba:	4648      	mov	r0, r9
  2bb0bc:	f7c4 e866 	blx	27f18c <_stack+0x1ff18c>
  2bb0c0:	4653      	mov	r3, sl
  2bb0c2:	4642      	mov	r2, r8
  2bb0c4:	6053      	str	r3, [r2, #4]
  2bb0c6:	68a2      	ldr	r2, [r4, #8]
  2bb0c8:	ab1e      	add	r3, sp, #120
  2bb0ca:	ad05      	add	r5, sp, #20
  2bb0cc:	605a      	str	r2, [r3, #4]
  2bb0ce:	9020      	str	r0, [sp, #128]
  2bb0d0:	921e      	str	r2, [sp, #120]
  2bb0d2:	1c28      	adds	r0, r5, #0
  2bb0d4:	1c32      	adds	r2, r6, #0
  2bb0d6:	9300      	str	r3, [sp, #0]
  2bb0d8:	4659      	mov	r1, fp
  2bb0da:	4643      	mov	r3, r8
  2bb0dc:	f7ff fe3a 	bl	2bad54 <_ZN6glitch4core21buildTextureTransformIfEENS0_8CMatrix4IT_EES3_RKNS0_8vector2dIS3_EES8_S8_>
  2bb0e0:	2350      	movs	r3, #80
  2bb0e2:	5ae1      	ldrh	r1, [r4, r3]
  2bb0e4:	2200      	movs	r2, #0
  2bb0e6:	1c2b      	adds	r3, r5, #0
  2bb0e8:	6ce0      	ldr	r0, [r4, #76]
  2bb0ea:	f17b fc57 	bl	43699c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE>
  2bb0ee:	2352      	movs	r3, #82
  2bb0f0:	5ae1      	ldrh	r1, [r4, r3]
  2bb0f2:	2200      	movs	r2, #0
  2bb0f4:	1c23      	adds	r3, r4, #0
  2bb0f6:	6ce0      	ldr	r0, [r4, #76]
  2bb0f8:	f17c feb0 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2bb0fc:	f7c7 f984 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bb100:	4b42      	ldr	r3, [pc, #264]	(2bb20c <_ZN3Map4drawEv+0x1a4>)
  2bb102:	4f43      	ldr	r7, [pc, #268]	(2bb210 <_ZN3Map4drawEv+0x1a8>)
  2bb104:	1c26      	adds	r6, r4, #0
  2bb106:	58c3      	ldr	r3, [r0, r3]
  2bb108:	6ce0      	ldr	r0, [r4, #76]
  2bb10a:	447f      	add	r7, pc
  2bb10c:	691d      	ldr	r5, [r3, #16]
  2bb10e:	364c      	adds	r6, #76
  2bb110:	22ff      	movs	r2, #255
  2bb112:	2800      	cmp	r0, #0
  2bb114:	d002      	beq.n	2bb11c <_ZN3Map4drawEv+0xb4>
  2bb116:	f178 fac3 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  2bb11a:	1c02      	adds	r2, r0, #0
  2bb11c:	1c28      	adds	r0, r5, #0
  2bb11e:	1c31      	adds	r1, r6, #0
  2bb120:	2300      	movs	r3, #0
  2bb122:	f1aa fe47 	bl	465db4 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  2bb126:	6a62      	ldr	r2, [r4, #36]
  2bb128:	69e3      	ldr	r3, [r4, #28]
  2bb12a:	6aa1      	ldr	r1, [r4, #40]
  2bb12c:	ad1a      	add	r5, sp, #104
  2bb12e:	1ad2      	subs	r2, r2, r3
  2bb130:	6a23      	ldr	r3, [r4, #32]
  2bb132:	ae16      	add	r6, sp, #88
  2bb134:	1acb      	subs	r3, r1, r3
  2bb136:	17d1      	asrs	r1, r2, #31
  2bb138:	1852      	adds	r2, r2, r1
  2bb13a:	404a      	eors	r2, r1
  2bb13c:	17d9      	asrs	r1, r3, #31
  2bb13e:	185b      	adds	r3, r3, r1
  2bb140:	404b      	eors	r3, r1
  2bb142:	6961      	ldr	r1, [r4, #20]
  2bb144:	4693      	mov	fp, r2
  2bb146:	4688      	mov	r8, r1
  2bb148:	69a1      	ldr	r1, [r4, #24]
  2bb14a:	4640      	mov	r0, r8
  2bb14c:	44c3      	add	fp, r8
  2bb14e:	468a      	mov	sl, r1
  2bb150:	4453      	add	r3, sl
  2bb152:	9303      	str	r3, [sp, #12]
  2bb154:	2301      	movs	r3, #1
  2bb156:	425b      	negs	r3, r3
  2bb158:	702b      	strb	r3, [r5, #0]
  2bb15a:	706b      	strb	r3, [r5, #1]
  2bb15c:	70ab      	strb	r3, [r5, #2]
  2bb15e:	70eb      	strb	r3, [r5, #3]
  2bb160:	712b      	strb	r3, [r5, #4]
  2bb162:	716b      	strb	r3, [r5, #5]
  2bb164:	71ab      	strb	r3, [r5, #6]
  2bb166:	71eb      	strb	r3, [r5, #7]
  2bb168:	722b      	strb	r3, [r5, #8]
  2bb16a:	726b      	strb	r3, [r5, #9]
  2bb16c:	72ab      	strb	r3, [r5, #10]
  2bb16e:	72eb      	strb	r3, [r5, #11]
  2bb170:	732b      	strb	r3, [r5, #12]
  2bb172:	736b      	strb	r3, [r5, #13]
  2bb174:	73ab      	strb	r3, [r5, #14]
  2bb176:	73eb      	strb	r3, [r5, #15]
  2bb178:	f7c3 ee0a 	blx	27ed90 <_stack+0x1fed90>
  2bb17c:	9925      	ldr	r1, [sp, #148]
  2bb17e:	f7c4 e806 	blx	27f18c <_stack+0x1ff18c>
  2bb182:	f7c3 ec08 	blx	27e994 <_stack+0x1fe994>
  2bb186:	9016      	str	r0, [sp, #88]
  2bb188:	4681      	mov	r9, r0
  2bb18a:	4650      	mov	r0, sl
  2bb18c:	f7c3 ee00 	blx	27ed90 <_stack+0x1fed90>
  2bb190:	9924      	ldr	r1, [sp, #144]
  2bb192:	f7c3 effc 	blx	27f18c <_stack+0x1ff18c>
  2bb196:	f7c3 ebfe 	blx	27e994 <_stack+0x1fe994>
  2bb19a:	6070      	str	r0, [r6, #4]
  2bb19c:	4658      	mov	r0, fp
  2bb19e:	f7c3 edf8 	blx	27ed90 <_stack+0x1fed90>
  2bb1a2:	1c01      	adds	r1, r0, #0
  2bb1a4:	9825      	ldr	r0, [sp, #148]
  2bb1a6:	f7c3 eff2 	blx	27f18c <_stack+0x1ff18c>
  2bb1aa:	f7c3 ebf4 	blx	27e994 <_stack+0x1fe994>
  2bb1ae:	60b0      	str	r0, [r6, #8]
  2bb1b0:	4683      	mov	fp, r0
  2bb1b2:	9803      	ldr	r0, [sp, #12]
  2bb1b4:	f7c3 edec 	blx	27ed90 <_stack+0x1fed90>
  2bb1b8:	1c01      	adds	r1, r0, #0
  2bb1ba:	9824      	ldr	r0, [sp, #144]
  2bb1bc:	f7c3 efe6 	blx	27f18c <_stack+0x1ff18c>
  2bb1c0:	f7c3 ebe8 	blx	27e994 <_stack+0x1fe994>
  2bb1c4:	4653      	mov	r3, sl
  2bb1c6:	60f0      	str	r0, [r6, #12]
  2bb1c8:	2b00      	cmp	r3, #0
  2bb1ca:	d10a      	bne.n	2bb1e2 <_ZN3Map4drawEv+0x17a>
  2bb1cc:	4649      	mov	r1, r9
  2bb1ce:	4642      	mov	r2, r8
  2bb1d0:	1a8b      	subs	r3, r1, r2
  2bb1d2:	4a10      	ldr	r2, [pc, #64]	(2bb214 <_ZN3Map4drawEv+0x1ac>)
  2bb1d4:	4659      	mov	r1, fp
  2bb1d6:	58ba      	ldr	r2, [r7, r2]
  2bb1d8:	6013      	str	r3, [r2, #0]
  2bb1da:	1acb      	subs	r3, r1, r3
  2bb1dc:	60b3      	str	r3, [r6, #8]
  2bb1de:	6963      	ldr	r3, [r4, #20]
  2bb1e0:	9316      	str	r3, [sp, #88]
  2bb1e2:	f7c7 f911 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bb1e6:	4b09      	ldr	r3, [pc, #36]	(2bb20c <_ZN3Map4drawEv+0x1a4>)
  2bb1e8:	2100      	movs	r1, #0
  2bb1ea:	1c22      	adds	r2, r4, #0
  2bb1ec:	58c3      	ldr	r3, [r0, r3]
  2bb1ee:	321c      	adds	r2, #28
  2bb1f0:	6918      	ldr	r0, [r3, #16]
  2bb1f2:	6803      	ldr	r3, [r0, #0]
  2bb1f4:	9100      	str	r1, [sp, #0]
  2bb1f6:	1c31      	adds	r1, r6, #0
  2bb1f8:	6b5f      	ldr	r7, [r3, #52]
  2bb1fa:	1c2b      	adds	r3, r5, #0
  2bb1fc:	47b8      	blx	r7
  2bb1fe:	b027      	add	sp, #156
  2bb200:	bc3c      	pop	{r2, r3, r4, r5}
  2bb202:	4690      	mov	r8, r2
  2bb204:	4699      	mov	r9, r3
  2bb206:	46a2      	mov	sl, r4
  2bb208:	46ab      	mov	fp, r5
  2bb20a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bb20c:	000179bc 	.word	0x000179bc
  2bb210:	003b8a7a 	.word	0x003b8a7a
  2bb214:	00001654 	.word	0x00001654
