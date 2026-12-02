/* _ZN14CStreamTexture11resetStreamEb
 * CStreamTexture::resetStream(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62730
 * Address: 0x002dfc49  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62730
 * Status: analysis listing
 */

002dfc48 <_ZN14CStreamTexture11resetStreamEb>:
  2dfc48:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dfc4a:	4647      	mov	r7, r8
  2dfc4c:	b480      	push	{r7}
  2dfc4e:	4d28      	ldr	r5, [pc, #160]	(2dfcf0 <_ZN14CStreamTexture11resetStreamEb+0xa8>)
  2dfc50:	b082      	sub	sp, #8
  2dfc52:	1c04      	adds	r4, r0, #0
  2dfc54:	447d      	add	r5, pc
  2dfc56:	1e0f      	subs	r7, r1, #0
  2dfc58:	d02f      	beq.n	2dfcba <_ZN14CStreamTexture11resetStreamEb+0x72>
  2dfc5a:	6c43      	ldr	r3, [r0, #68]
  2dfc5c:	9301      	str	r3, [sp, #4]
  2dfc5e:	2b00      	cmp	r3, #0
  2dfc60:	d002      	beq.n	2dfc68 <_ZN14CStreamTexture11resetStreamEb+0x20>
  2dfc62:	685a      	ldr	r2, [r3, #4]
  2dfc64:	3201      	adds	r2, #1
  2dfc66:	605a      	str	r2, [r3, #4]
  2dfc68:	6d26      	ldr	r6, [r4, #80]
  2dfc6a:	2102      	movs	r1, #2
  2dfc6c:	2200      	movs	r2, #0
  2dfc6e:	6870      	ldr	r0, [r6, #4]
  2dfc70:	f159 fb52 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dfc74:	ab01      	add	r3, sp, #4
  2dfc76:	1c01      	adds	r1, r0, #0
  2dfc78:	2200      	movs	r2, #0
  2dfc7a:	1c30      	adds	r0, r6, #0
  2dfc7c:	4698      	mov	r8, r3
  2dfc7e:	f158 f8ed 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2dfc82:	6d66      	ldr	r6, [r4, #84]
  2dfc84:	2102      	movs	r1, #2
  2dfc86:	2200      	movs	r2, #0
  2dfc88:	6870      	ldr	r0, [r6, #4]
  2dfc8a:	f159 fb45 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dfc8e:	4643      	mov	r3, r8
  2dfc90:	1c01      	adds	r1, r0, #0
  2dfc92:	2200      	movs	r2, #0
  2dfc94:	1c30      	adds	r0, r6, #0
  2dfc96:	f158 f8e1 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2dfc9a:	4b16      	ldr	r3, [pc, #88]	(2dfcf4 <_ZN14CStreamTexture11resetStreamEb+0xac>)
  2dfc9c:	58eb      	ldr	r3, [r5, r3]
  2dfc9e:	781b      	ldrb	r3, [r3, #0]
  2dfca0:	2b00      	cmp	r3, #0
  2dfca2:	d019      	beq.n	2dfcd8 <_ZN14CStreamTexture11resetStreamEb+0x90>
  2dfca4:	f001 fd9c 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2dfca8:	6f23      	ldr	r3, [r4, #112]
  2dfcaa:	6859      	ldr	r1, [r3, #4]
  2dfcac:	f001 fbbc 	bl	2e1428 <_ZN21CStreamTextureManager14SetFreeTextureEi>
  2dfcb0:	9801      	ldr	r0, [sp, #4]
  2dfcb2:	2800      	cmp	r0, #0
  2dfcb4:	d001      	beq.n	2dfcba <_ZN14CStreamTexture11resetStreamEb+0x72>
  2dfcb6:	f7a2 fa19 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dfcba:	2301      	movs	r3, #1
  2dfcbc:	405f      	eors	r7, r3
  2dfcbe:	2361      	movs	r3, #97
  2dfcc0:	54e7      	strb	r7, [r4, r3]
  2dfcc2:	6ca3      	ldr	r3, [r4, #72]
  2dfcc4:	b002      	add	sp, #8
  2dfcc6:	64e3      	str	r3, [r4, #76]
  2dfcc8:	2300      	movs	r3, #0
  2dfcca:	64a3      	str	r3, [r4, #72]
  2dfccc:	2301      	movs	r3, #1
  2dfcce:	425b      	negs	r3, r3
  2dfcd0:	63e3      	str	r3, [r4, #60]
  2dfcd2:	bc04      	pop	{r2}
  2dfcd4:	4690      	mov	r8, r2
  2dfcd6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dfcd8:	f7a2 fb96 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dfcdc:	4b06      	ldr	r3, [pc, #24]	(2dfcf8 <_ZN14CStreamTexture11resetStreamEb+0xb0>)
  2dfcde:	6ca1      	ldr	r1, [r4, #72]
  2dfce0:	58c3      	ldr	r3, [r0, r3]
  2dfce2:	691a      	ldr	r2, [r3, #16]
  2dfce4:	23e0      	movs	r3, #224
  2dfce6:	58d0      	ldr	r0, [r2, r3]
  2dfce8:	f7da ffc6 	bl	2bac78 <_ZN6glitch5video15CTextureManager13removeTextureEPNS0_8ITextureE>
  2dfcec:	e7e0      	b.n	2dfcb0 <_ZN14CStreamTexture11resetStreamEb+0x68>
  2dfcee:	46c0      	nop			(mov r8, r8)
  2dfcf0:	00393f30 	.word	0x00393f30
  2dfcf4:	00000754 	.word	0x00000754
  2dfcf8:	000179bc 	.word	0x000179bc
