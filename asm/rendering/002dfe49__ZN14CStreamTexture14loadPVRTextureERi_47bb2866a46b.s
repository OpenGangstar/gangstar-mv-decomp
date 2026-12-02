/* _ZN14CStreamTexture14loadPVRTextureERi
 * CStreamTexture::loadPVRTexture(int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51170
 * Address: 0x002dfe49  Size: 0x560
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51170
 * Status: analysis listing
 */

002dfe48 <_ZN14CStreamTexture14loadPVRTextureERi>:
  2dfe48:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dfe4a:	465f      	mov	r7, fp
  2dfe4c:	4656      	mov	r6, sl
  2dfe4e:	464d      	mov	r5, r9
  2dfe50:	4644      	mov	r4, r8
  2dfe52:	b4f0      	push	{r4, r5, r6, r7}
  2dfe54:	4c92      	ldr	r4, [pc, #584]	(2e00a0 <_ZN14CStreamTexture14loadPVRTextureERi+0x258>)
  2dfe56:	4b93      	ldr	r3, [pc, #588]	(2e00a4 <_ZN14CStreamTexture14loadPVRTextureERi+0x25c>)
  2dfe58:	b099      	sub	sp, #100
  2dfe5a:	447c      	add	r4, pc
  2dfe5c:	58e3      	ldr	r3, [r4, r3]
  2dfe5e:	1c05      	adds	r5, r0, #0
  2dfe60:	781e      	ldrb	r6, [r3, #0]
  2dfe62:	2e00      	cmp	r6, #0
  2dfe64:	d009      	beq.n	2dfe7a <_ZN14CStreamTexture14loadPVRTextureERi+0x32>
  2dfe66:	2300      	movs	r3, #0
  2dfe68:	600b      	str	r3, [r1, #0]
  2dfe6a:	2000      	movs	r0, #0
  2dfe6c:	b019      	add	sp, #100
  2dfe6e:	bc3c      	pop	{r2, r3, r4, r5}
  2dfe70:	4690      	mov	r8, r2
  2dfe72:	4699      	mov	r9, r3
  2dfe74:	46a2      	mov	sl, r4
  2dfe76:	46ab      	mov	fp, r5
  2dfe78:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dfe7a:	4a8b      	ldr	r2, [pc, #556]	(2e00a8 <_ZN14CStreamTexture14loadPVRTextureERi+0x260>)
  2dfe7c:	6f43      	ldr	r3, [r0, #116]
  2dfe7e:	58a2      	ldr	r2, [r4, r2]
  2dfe80:	1c58      	adds	r0, r3, #1
  2dfe82:	6812      	ldr	r2, [r2, #0]
  2dfe84:	6768      	str	r0, [r5, #116]
  2dfe86:	4293      	cmp	r3, r2
  2dfe88:	dbed      	blt.n	2dfe66 <_ZN14CStreamTexture14loadPVRTextureERi+0x1e>
  2dfe8a:	6828      	ldr	r0, [r5, #0]
  2dfe8c:	f7a2 f92e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dfe90:	4b86      	ldr	r3, [pc, #536]	(2e00ac <_ZN14CStreamTexture14loadPVRTextureERi+0x264>)
  2dfe92:	602e      	str	r6, [r5, #0]
  2dfe94:	58e3      	ldr	r3, [r4, r3]
  2dfe96:	781b      	ldrb	r3, [r3, #0]
  2dfe98:	4698      	mov	r8, r3
  2dfe9a:	2b00      	cmp	r3, #0
  2dfe9c:	d000      	beq.n	2dfea0 <_ZN14CStreamTexture14loadPVRTextureERi+0x58>
  2dfe9e:	e119      	b.n	2e00d4 <_ZN14CStreamTexture14loadPVRTextureERi+0x28c>
  2dfea0:	4b83      	ldr	r3, [pc, #524]	(2e00b0 <_ZN14CStreamTexture14loadPVRTextureERi+0x268>)
  2dfea2:	58e3      	ldr	r3, [r4, r3]
  2dfea4:	781b      	ldrb	r3, [r3, #0]
  2dfea6:	469a      	mov	sl, r3
  2dfea8:	2b00      	cmp	r3, #0
  2dfeaa:	d000      	beq.n	2dfeae <_ZN14CStreamTexture14loadPVRTextureERi+0x66>
  2dfeac:	e214      	b.n	2e02d8 <_ZN14CStreamTexture14loadPVRTextureERi+0x490>
  2dfeae:	4b81      	ldr	r3, [pc, #516]	(2e00b4 <_ZN14CStreamTexture14loadPVRTextureERi+0x26c>)
  2dfeb0:	58e3      	ldr	r3, [r4, r3]
  2dfeb2:	781f      	ldrb	r7, [r3, #0]
  2dfeb4:	2f00      	cmp	r7, #0
  2dfeb6:	d000      	beq.n	2dfeba <_ZN14CStreamTexture14loadPVRTextureERi+0x72>
  2dfeb8:	e239      	b.n	2e032e <_ZN14CStreamTexture14loadPVRTextureERi+0x4e6>
  2dfeba:	4b7f      	ldr	r3, [pc, #508]	(2e00b8 <_ZN14CStreamTexture14loadPVRTextureERi+0x270>)
  2dfebc:	200d      	movs	r0, #13
  2dfebe:	58e3      	ldr	r3, [r4, r3]
  2dfec0:	681e      	ldr	r6, [r3, #0]
  2dfec2:	4698      	mov	r8, r3
  2dfec4:	7b72      	ldrb	r2, [r6, #13]
  2dfec6:	7b31      	ldrb	r1, [r6, #12]
  2dfec8:	7bf3      	ldrb	r3, [r6, #15]
  2dfeca:	0212      	lsls	r2, r2, #8
  2dfecc:	430a      	orrs	r2, r1
  2dfece:	7bb1      	ldrb	r1, [r6, #14]
  2dfed0:	021b      	lsls	r3, r3, #8
  2dfed2:	430b      	orrs	r3, r1
  2dfed4:	4353      	muls	r3, r2
  2dfed6:	7c32      	ldrb	r2, [r6, #16]
  2dfed8:	1c31      	adds	r1, r6, #0
  2dfeda:	3112      	adds	r1, #18
  2dfedc:	4353      	muls	r3, r2
  2dfede:	9100      	str	r1, [sp, #0]
  2dfee0:	17da      	asrs	r2, r3, #31
  2dfee2:	0f52      	lsrs	r2, r2, #29
  2dfee4:	18d3      	adds	r3, r2, r3
  2dfee6:	10db      	asrs	r3, r3, #3
  2dfee8:	469b      	mov	fp, r3
  2dfeea:	2380      	movs	r3, #128
  2dfeec:	00db      	lsls	r3, r3, #3
  2dfeee:	9302      	str	r3, [sp, #8]
  2dfef0:	9303      	str	r3, [sp, #12]
  2dfef2:	2301      	movs	r3, #1
  2dfef4:	4699      	mov	r9, r3
  2dfef6:	9304      	str	r3, [sp, #16]
  2dfef8:	2200      	movs	r2, #0
  2dfefa:	230d      	movs	r3, #13
  2dfefc:	9701      	str	r7, [sp, #4]
  2dfefe:	f170 ffe7 	bl	450ed0 <_ZN6glitch5video12pixel_format7convertENS0_14E_PIXEL_FORMATEPKvjS2_Pvjjjb>
  2dff02:	7bf3      	ldrb	r3, [r6, #15]
  2dff04:	7bb2      	ldrb	r2, [r6, #14]
  2dff06:	7b31      	ldrb	r1, [r6, #12]
  2dff08:	021b      	lsls	r3, r3, #8
  2dff0a:	4313      	orrs	r3, r2
  2dff0c:	aa0a      	add	r2, sp, #40
  2dff0e:	4692      	mov	sl, r2
  2dff10:	7b72      	ldrb	r2, [r6, #13]
  2dff12:	202c      	movs	r0, #44
  2dff14:	0212      	lsls	r2, r2, #8
  2dff16:	430a      	orrs	r2, r1
  2dff18:	4968      	ldr	r1, [pc, #416]	(2e00bc <_ZN14CStreamTexture14loadPVRTextureERi+0x274>)
  2dff1a:	920a      	str	r2, [sp, #40]
  2dff1c:	4652      	mov	r2, sl
  2dff1e:	6053      	str	r3, [r2, #4]
  2dff20:	1861      	adds	r1, r4, r1
  2dff22:	4a67      	ldr	r2, [pc, #412]	(2e00c0 <_ZN14CStreamTexture14loadPVRTextureERi+0x278>)
  2dff24:	2301      	movs	r3, #1
  2dff26:	f7a1 fafb 	bl	281520 <_Z11CustomAllocjPKcii>
  2dff2a:	4642      	mov	r2, r8
  2dff2c:	6813      	ldr	r3, [r2, #0]
  2dff2e:	465a      	mov	r2, fp
  2dff30:	9200      	str	r2, [sp, #0]
  2dff32:	464a      	mov	r2, r9
  2dff34:	9202      	str	r2, [sp, #8]
  2dff36:	6e69      	ldr	r1, [r5, #100]
  2dff38:	3312      	adds	r3, #18
  2dff3a:	4652      	mov	r2, sl
  2dff3c:	1c06      	adds	r6, r0, #0
  2dff3e:	9701      	str	r7, [sp, #4]
  2dff40:	9703      	str	r7, [sp, #12]
  2dff42:	f177 fccb 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2dff46:	2361      	movs	r3, #97
  2dff48:	5ceb      	ldrb	r3, [r5, r3]
  2dff4a:	2b00      	cmp	r3, #0
  2dff4c:	d031      	beq.n	2dffb2 <_ZN14CStreamTexture14loadPVRTextureERi+0x16a>
  2dff4e:	6ceb      	ldr	r3, [r5, #76]
  2dff50:	2b00      	cmp	r3, #0
  2dff52:	d02e      	beq.n	2dffb2 <_ZN14CStreamTexture14loadPVRTextureERi+0x16a>
  2dff54:	6c6b      	ldr	r3, [r5, #68]
  2dff56:	9315      	str	r3, [sp, #84]
  2dff58:	2b00      	cmp	r3, #0
  2dff5a:	d002      	beq.n	2dff62 <_ZN14CStreamTexture14loadPVRTextureERi+0x11a>
  2dff5c:	685a      	ldr	r2, [r3, #4]
  2dff5e:	3201      	adds	r2, #1
  2dff60:	605a      	str	r2, [r3, #4]
  2dff62:	6d6f      	ldr	r7, [r5, #84]
  2dff64:	2102      	movs	r1, #2
  2dff66:	2200      	movs	r2, #0
  2dff68:	6878      	ldr	r0, [r7, #4]
  2dff6a:	f159 f9d5 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dff6e:	ab15      	add	r3, sp, #84
  2dff70:	1c01      	adds	r1, r0, #0
  2dff72:	2200      	movs	r2, #0
  2dff74:	1c38      	adds	r0, r7, #0
  2dff76:	4698      	mov	r8, r3
  2dff78:	f157 ff70 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2dff7c:	6d2f      	ldr	r7, [r5, #80]
  2dff7e:	2102      	movs	r1, #2
  2dff80:	2200      	movs	r2, #0
  2dff82:	6878      	ldr	r0, [r7, #4]
  2dff84:	f159 f9c8 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dff88:	2200      	movs	r2, #0
  2dff8a:	1c01      	adds	r1, r0, #0
  2dff8c:	4643      	mov	r3, r8
  2dff8e:	1c38      	adds	r0, r7, #0
  2dff90:	f157 ff64 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2dff94:	f7a2 fa38 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dff98:	4b4a      	ldr	r3, [pc, #296]	(2e00c4 <_ZN14CStreamTexture14loadPVRTextureERi+0x27c>)
  2dff9a:	6ce9      	ldr	r1, [r5, #76]
  2dff9c:	58c3      	ldr	r3, [r0, r3]
  2dff9e:	691a      	ldr	r2, [r3, #16]
  2dffa0:	23e0      	movs	r3, #224
  2dffa2:	58d0      	ldr	r0, [r2, r3]
  2dffa4:	f7da fe68 	bl	2bac78 <_ZN6glitch5video15CTextureManager13removeTextureEPNS0_8ITextureE>
  2dffa8:	9815      	ldr	r0, [sp, #84]
  2dffaa:	2800      	cmp	r0, #0
  2dffac:	d001      	beq.n	2dffb2 <_ZN14CStreamTexture14loadPVRTextureERi+0x16a>
  2dffae:	f7a2 f89d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dffb2:	2360      	movs	r3, #96
  2dffb4:	5ceb      	ldrb	r3, [r5, r3]
  2dffb6:	1d2f      	adds	r7, r5, #4
  2dffb8:	2b00      	cmp	r3, #0
  2dffba:	d000      	beq.n	2dffbe <_ZN14CStreamTexture14loadPVRTextureERi+0x176>
  2dffbc:	3718      	adds	r7, #24
  2dffbe:	f7a2 fa23 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dffc2:	4b40      	ldr	r3, [pc, #256]	(2e00c4 <_ZN14CStreamTexture14loadPVRTextureERi+0x27c>)
  2dffc4:	58c3      	ldr	r3, [r0, r3]
  2dffc6:	6978      	ldr	r0, [r7, #20]
  2dffc8:	691a      	ldr	r2, [r3, #16]
  2dffca:	23e0      	movs	r3, #224
  2dffcc:	58d1      	ldr	r1, [r2, r3]
  2dffce:	1c3b      	adds	r3, r7, #0
  2dffd0:	3310      	adds	r3, #16
  2dffd2:	1c3a      	adds	r2, r7, #0
  2dffd4:	4298      	cmp	r0, r3
  2dffd6:	d000      	beq.n	2dffda <_ZN14CStreamTexture14loadPVRTextureERi+0x192>
  2dffd8:	683a      	ldr	r2, [r7, #0]
  2dffda:	9617      	str	r6, [sp, #92]
  2dffdc:	2e00      	cmp	r6, #0
  2dffde:	d002      	beq.n	2dffe6 <_ZN14CStreamTexture14loadPVRTextureERi+0x19e>
  2dffe0:	6873      	ldr	r3, [r6, #4]
  2dffe2:	3301      	adds	r3, #1
  2dffe4:	6073      	str	r3, [r6, #4]
  2dffe6:	2301      	movs	r3, #1
  2dffe8:	9300      	str	r3, [sp, #0]
  2dffea:	a816      	add	r0, sp, #88
  2dffec:	ab17      	add	r3, sp, #92
  2dffee:	f168 fb7b 	bl	4486e8 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKN5boost13intrusive_ptrINS0_6CImageEEEb>
  2dfff2:	9816      	ldr	r0, [sp, #88]
  2dfff4:	64a8      	str	r0, [r5, #72]
  2dfff6:	2800      	cmp	r0, #0
  2dfff8:	d001      	beq.n	2dfffe <_ZN14CStreamTexture14loadPVRTextureERi+0x1b6>
  2dfffa:	f7a2 f877 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dfffe:	9817      	ldr	r0, [sp, #92]
  2e0000:	2800      	cmp	r0, #0
  2e0002:	d001      	beq.n	2e0008 <_ZN14CStreamTexture14loadPVRTextureERi+0x1c0>
  2e0004:	f7a2 f872 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0008:	4b2f      	ldr	r3, [pc, #188]	(2e00c8 <_ZN14CStreamTexture14loadPVRTextureERi+0x280>)
  2e000a:	6cae      	ldr	r6, [r5, #72]
  2e000c:	58e3      	ldr	r3, [r4, r3]
  2e000e:	6cf1      	ldr	r1, [r6, #76]
  2e0010:	681f      	ldr	r7, [r3, #0]
  2e0012:	1c38      	adds	r0, r7, #0
  2e0014:	f79e eab4 	blx	27e580 <_stack+0x1fe580>
  2e0018:	2800      	cmp	r0, #0
  2e001a:	d107      	bne.n	2e002c <_ZN14CStreamTexture14loadPVRTextureERi+0x1e4>
  2e001c:	64f7      	str	r7, [r6, #76]
  2e001e:	2244      	movs	r2, #68
  2e0020:	5ab1      	ldrh	r1, [r6, r2]
  2e0022:	2380      	movs	r3, #128
  2e0024:	005b      	lsls	r3, r3, #1
  2e0026:	430b      	orrs	r3, r1
  2e0028:	52b3      	strh	r3, [r6, r2]
  2e002a:	6cae      	ldr	r6, [r5, #72]
  2e002c:	9614      	str	r6, [sp, #80]
  2e002e:	2e00      	cmp	r6, #0
  2e0030:	d002      	beq.n	2e0038 <_ZN14CStreamTexture14loadPVRTextureERi+0x1f0>
  2e0032:	6873      	ldr	r3, [r6, #4]
  2e0034:	3301      	adds	r3, #1
  2e0036:	6073      	str	r3, [r6, #4]
  2e0038:	2360      	movs	r3, #96
  2e003a:	5ceb      	ldrb	r3, [r5, r3]
  2e003c:	2b00      	cmp	r3, #0
  2e003e:	d100      	bne.n	2e0042 <_ZN14CStreamTexture14loadPVRTextureERi+0x1fa>
  2e0040:	e0d8      	b.n	2e01f4 <_ZN14CStreamTexture14loadPVRTextureERi+0x3ac>
  2e0042:	4b22      	ldr	r3, [pc, #136]	(2e00cc <_ZN14CStreamTexture14loadPVRTextureERi+0x284>)
  2e0044:	ae13      	add	r6, sp, #76
  2e0046:	1c2a      	adds	r2, r5, #0
  2e0048:	58e3      	ldr	r3, [r4, r3]
  2e004a:	6da9      	ldr	r1, [r5, #88]
  2e004c:	3254      	adds	r2, #84
  2e004e:	6818      	ldr	r0, [r3, #0]
  2e0050:	6803      	ldr	r3, [r0, #0]
  2e0052:	6a1f      	ldr	r7, [r3, #32]
  2e0054:	2300      	movs	r3, #0
  2e0056:	9313      	str	r3, [sp, #76]
  2e0058:	1c33      	adds	r3, r6, #0
  2e005a:	47b8      	blx	r7
  2e005c:	1c30      	adds	r0, r6, #0
  2e005e:	f7b0 fcd9 	bl	290a14 <_ZN5boost13intrusive_ptrIN6glitch5video27CMaterialVertexAttributeMapEED1Ev>
  2e0062:	6d6e      	ldr	r6, [r5, #84]
  2e0064:	2102      	movs	r1, #2
  2e0066:	2200      	movs	r2, #0
  2e0068:	6870      	ldr	r0, [r6, #4]
  2e006a:	f159 f955 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e006e:	ab14      	add	r3, sp, #80
  2e0070:	1c01      	adds	r1, r0, #0
  2e0072:	2200      	movs	r2, #0
  2e0074:	1c30      	adds	r0, r6, #0
  2e0076:	f157 fef1 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2e007a:	4b15      	ldr	r3, [pc, #84]	(2e00d0 <_ZN14CStreamTexture14loadPVRTextureERi+0x288>)
  2e007c:	58e3      	ldr	r3, [r4, r3]
  2e007e:	781b      	ldrb	r3, [r3, #0]
  2e0080:	2b00      	cmp	r3, #0
  2e0082:	d100      	bne.n	2e0086 <_ZN14CStreamTexture14loadPVRTextureERi+0x23e>
  2e0084:	e106      	b.n	2e0294 <_ZN14CStreamTexture14loadPVRTextureERi+0x44c>
  2e0086:	2361      	movs	r3, #97
  2e0088:	2200      	movs	r2, #0
  2e008a:	54ea      	strb	r2, [r5, r3]
  2e008c:	9b14      	ldr	r3, [sp, #80]
  2e008e:	2001      	movs	r0, #1
  2e0090:	2b00      	cmp	r3, #0
  2e0092:	d100      	bne.n	2e0096 <_ZN14CStreamTexture14loadPVRTextureERi+0x24e>
  2e0094:	e6ea      	b.n	2dfe6c <_ZN14CStreamTexture14loadPVRTextureERi+0x24>
  2e0096:	1c18      	adds	r0, r3, #0
  2e0098:	f7a2 f828 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e009c:	2001      	movs	r0, #1
  2e009e:	e6e5      	b.n	2dfe6c <_ZN14CStreamTexture14loadPVRTextureERi+0x24>
  2e00a0:	00393d2a 	.word	0x00393d2a
  2e00a4:	0000266c 	.word	0x0000266c
  2e00a8:	00001b68 	.word	0x00001b68
  2e00ac:	00000754 	.word	0x00000754
  2e00b0:	00001eec 	.word	0x00001eec
  2e00b4:	00001d28 	.word	0x00001d28
  2e00b8:	00002b2c 	.word	0x00002b2c
  2e00bc:	fff47a24 	.word	0xfff47a24
  2e00c0:	0000012f 	.word	0x0000012f
  2e00c4:	000179bc 	.word	0x000179bc
  2e00c8:	00000c38 	.word	0x00000c38
  2e00cc:	00000b24 	.word	0x00000b24
  2e00d0:	00001d6c 	.word	0x00001d6c
  2e00d4:	4fb0      	ldr	r7, [pc, #704]	(2e0398 <_ZN14CStreamTexture14loadPVRTextureERi+0x550>)
  2e00d6:	59e3      	ldr	r3, [r4, r7]
  2e00d8:	46b8      	mov	r8, r7
  2e00da:	781b      	ldrb	r3, [r3, #0]
  2e00dc:	2b00      	cmp	r3, #0
  2e00de:	d100      	bne.n	2e00e2 <_ZN14CStreamTexture14loadPVRTextureERi+0x29a>
  2e00e0:	e0c6      	b.n	2e0270 <_ZN14CStreamTexture14loadPVRTextureERi+0x428>
  2e00e2:	4fae      	ldr	r7, [pc, #696]	(2e039c <_ZN14CStreamTexture14loadPVRTextureERi+0x554>)
  2e00e4:	2361      	movs	r3, #97
  2e00e6:	5ceb      	ldrb	r3, [r5, r3]
  2e00e8:	2b00      	cmp	r3, #0
  2e00ea:	d02e      	beq.n	2e014a <_ZN14CStreamTexture14loadPVRTextureERi+0x302>
  2e00ec:	6ceb      	ldr	r3, [r5, #76]
  2e00ee:	2b00      	cmp	r3, #0
  2e00f0:	d02b      	beq.n	2e014a <_ZN14CStreamTexture14loadPVRTextureERi+0x302>
  2e00f2:	6c6b      	ldr	r3, [r5, #68]
  2e00f4:	9315      	str	r3, [sp, #84]
  2e00f6:	2b00      	cmp	r3, #0
  2e00f8:	d002      	beq.n	2e0100 <_ZN14CStreamTexture14loadPVRTextureERi+0x2b8>
  2e00fa:	685a      	ldr	r2, [r3, #4]
  2e00fc:	3201      	adds	r2, #1
  2e00fe:	605a      	str	r2, [r3, #4]
  2e0100:	6d6e      	ldr	r6, [r5, #84]
  2e0102:	2102      	movs	r1, #2
  2e0104:	2200      	movs	r2, #0
  2e0106:	6870      	ldr	r0, [r6, #4]
  2e0108:	f159 f906 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e010c:	aa15      	add	r2, sp, #84
  2e010e:	4692      	mov	sl, r2
  2e0110:	1c01      	adds	r1, r0, #0
  2e0112:	4653      	mov	r3, sl
  2e0114:	1c30      	adds	r0, r6, #0
  2e0116:	2200      	movs	r2, #0
  2e0118:	f157 fea0 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2e011c:	6d2e      	ldr	r6, [r5, #80]
  2e011e:	2102      	movs	r1, #2
  2e0120:	2200      	movs	r2, #0
  2e0122:	6870      	ldr	r0, [r6, #4]
  2e0124:	f159 f8f8 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e0128:	2200      	movs	r2, #0
  2e012a:	1c01      	adds	r1, r0, #0
  2e012c:	4653      	mov	r3, sl
  2e012e:	1c30      	adds	r0, r6, #0
  2e0130:	f157 fe94 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2e0134:	f001 fb54 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2e0138:	6f2b      	ldr	r3, [r5, #112]
  2e013a:	6859      	ldr	r1, [r3, #4]
  2e013c:	f001 f974 	bl	2e1428 <_ZN21CStreamTextureManager14SetFreeTextureEi>
  2e0140:	9815      	ldr	r0, [sp, #84]
  2e0142:	2800      	cmp	r0, #0
  2e0144:	d001      	beq.n	2e014a <_ZN14CStreamTexture14loadPVRTextureERi+0x302>
  2e0146:	f7a1 ffd1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e014a:	f001 fb49 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2e014e:	f001 fb71 	bl	2e1834 <_ZN21CStreamTextureManager14GetFreeTextureEv>
  2e0152:	59e3      	ldr	r3, [r4, r7]
  2e0154:	4647      	mov	r7, r8
  2e0156:	1c06      	adds	r6, r0, #0
  2e0158:	6819      	ldr	r1, [r3, #0]
  2e015a:	59e3      	ldr	r3, [r4, r7]
  2e015c:	6800      	ldr	r0, [r0, #0]
  2e015e:	2234      	movs	r2, #52
  2e0160:	781b      	ldrb	r3, [r3, #0]
  2e0162:	2b00      	cmp	r3, #0
  2e0164:	d100      	bne.n	2e0168 <_ZN14CStreamTexture14loadPVRTextureERi+0x320>
  2e0166:	2212      	movs	r2, #18
  2e0168:	1889      	adds	r1, r1, r2
  2e016a:	2200      	movs	r2, #0
  2e016c:	f174 f85e 	bl	45422c <_ZN6glitch5video8ITexture7setDataEPvbb>
  2e0170:	6830      	ldr	r0, [r6, #0]
  2e0172:	2343      	movs	r3, #67
  2e0174:	5cc3      	ldrb	r3, [r0, r3]
  2e0176:	079a      	lsls	r2, r3, #30
  2e0178:	d558      	bpl.n	2e022c <_ZN14CStreamTexture14loadPVRTextureERi+0x3e4>
  2e017a:	6b03      	ldr	r3, [r0, #48]
  2e017c:	2b00      	cmp	r3, #0
  2e017e:	d02e      	beq.n	2e01de <_ZN14CStreamTexture14loadPVRTextureERi+0x396>
  2e0180:	2344      	movs	r3, #68
  2e0182:	5ac1      	ldrh	r1, [r0, r3]
  2e0184:	2201      	movs	r2, #1
  2e0186:	2706      	movs	r7, #6
  2e0188:	430a      	orrs	r2, r1
  2e018a:	52c2      	strh	r2, [r0, r3]
  2e018c:	6bc2      	ldr	r2, [r0, #60]
  2e018e:	2303      	movs	r3, #3
  2e0190:	46bc      	mov	ip, r7
  2e0192:	4013      	ands	r3, r2
  2e0194:	2b02      	cmp	r3, #2
  2e0196:	d001      	beq.n	2e019c <_ZN14CStreamTexture14loadPVRTextureERi+0x354>
  2e0198:	2201      	movs	r2, #1
  2e019a:	4694      	mov	ip, r2
  2e019c:	2342      	movs	r3, #66
  2e019e:	271f      	movs	r7, #31
  2e01a0:	5cc1      	ldrb	r1, [r0, r3]
  2e01a2:	46b9      	mov	r9, r7
  2e01a4:	2300      	movs	r3, #0
  2e01a6:	2201      	movs	r2, #1
  2e01a8:	2742      	movs	r7, #66
  2e01aa:	9307      	str	r3, [sp, #28]
  2e01ac:	4692      	mov	sl, r2
  2e01ae:	46b8      	mov	r8, r7
  2e01b0:	6b47      	ldr	r7, [r0, #52]
  2e01b2:	3101      	adds	r1, #1
  2e01b4:	0089      	lsls	r1, r1, #2
  2e01b6:	1879      	adds	r1, r7, r1
  2e01b8:	095f      	lsrs	r7, r3, #5
  2e01ba:	00bf      	lsls	r7, r7, #2
  2e01bc:	464a      	mov	r2, r9
  2e01be:	19c9      	adds	r1, r1, r7
  2e01c0:	401a      	ands	r2, r3
  2e01c2:	4657      	mov	r7, sl
  2e01c4:	4097      	lsls	r7, r2
  2e01c6:	680a      	ldr	r2, [r1, #0]
  2e01c8:	4317      	orrs	r7, r2
  2e01ca:	600f      	str	r7, [r1, #0]
  2e01cc:	9a07      	ldr	r2, [sp, #28]
  2e01ce:	4647      	mov	r7, r8
  2e01d0:	5dc1      	ldrb	r1, [r0, r7]
  2e01d2:	3201      	adds	r2, #1
  2e01d4:	9207      	str	r2, [sp, #28]
  2e01d6:	185b      	adds	r3, r3, r1
  2e01d8:	4594      	cmp	ip, r2
  2e01da:	dce9      	bgt.n	2e01b0 <_ZN14CStreamTexture14loadPVRTextureERi+0x368>
  2e01dc:	6830      	ldr	r0, [r6, #0]
  2e01de:	2100      	movs	r1, #0
  2e01e0:	f173 ffe2 	bl	4541a8 <_ZN6glitch5video8ITexture4bindEb>
  2e01e4:	6833      	ldr	r3, [r6, #0]
  2e01e6:	1c28      	adds	r0, r5, #0
  2e01e8:	672e      	str	r6, [r5, #112]
  2e01ea:	64ab      	str	r3, [r5, #72]
  2e01ec:	f7ff fbd8 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2e01f0:	6cae      	ldr	r6, [r5, #72]
  2e01f2:	e71b      	b.n	2e002c <_ZN14CStreamTexture14loadPVRTextureERi+0x1e4>
  2e01f4:	4a6a      	ldr	r2, [pc, #424]	(2e03a0 <_ZN14CStreamTexture14loadPVRTextureERi+0x558>)
  2e01f6:	6da9      	ldr	r1, [r5, #88]
  2e01f8:	58a2      	ldr	r2, [r4, r2]
  2e01fa:	ac10      	add	r4, sp, #64
  2e01fc:	6810      	ldr	r0, [r2, #0]
  2e01fe:	6802      	ldr	r2, [r0, #0]
  2e0200:	6a16      	ldr	r6, [r2, #32]
  2e0202:	1c2a      	adds	r2, r5, #0
  2e0204:	3250      	adds	r2, #80
  2e0206:	9310      	str	r3, [sp, #64]
  2e0208:	1c23      	adds	r3, r4, #0
  2e020a:	47b0      	blx	r6
  2e020c:	1c20      	adds	r0, r4, #0
  2e020e:	f7b0 fc01 	bl	290a14 <_ZN5boost13intrusive_ptrIN6glitch5video27CMaterialVertexAttributeMapEED1Ev>
  2e0212:	6d2c      	ldr	r4, [r5, #80]
  2e0214:	2102      	movs	r1, #2
  2e0216:	2200      	movs	r2, #0
  2e0218:	6860      	ldr	r0, [r4, #4]
  2e021a:	f159 f87d 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e021e:	2200      	movs	r2, #0
  2e0220:	1c01      	adds	r1, r0, #0
  2e0222:	ab14      	add	r3, sp, #80
  2e0224:	1c20      	adds	r0, r4, #0
  2e0226:	f157 fe19 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2e022a:	e72c      	b.n	2e0086 <_ZN14CStreamTexture14loadPVRTextureERi+0x23e>
  2e022c:	6b03      	ldr	r3, [r0, #48]
  2e022e:	2b00      	cmp	r3, #0
  2e0230:	d0d5      	beq.n	2e01de <_ZN14CStreamTexture14loadPVRTextureERi+0x396>
  2e0232:	2344      	movs	r3, #68
  2e0234:	5ac1      	ldrh	r1, [r0, r3]
  2e0236:	2201      	movs	r2, #1
  2e0238:	430a      	orrs	r2, r1
  2e023a:	52c2      	strh	r2, [r0, r3]
  2e023c:	6bc2      	ldr	r2, [r0, #60]
  2e023e:	2342      	movs	r3, #66
  2e0240:	5cc1      	ldrb	r1, [r0, r3]
  2e0242:	2303      	movs	r3, #3
  2e0244:	4013      	ands	r3, r2
  2e0246:	2206      	movs	r2, #6
  2e0248:	2b02      	cmp	r3, #2
  2e024a:	d000      	beq.n	2e024e <_ZN14CStreamTexture14loadPVRTextureERi+0x406>
  2e024c:	2201      	movs	r2, #1
  2e024e:	1c4b      	adds	r3, r1, #1
  2e0250:	4351      	muls	r1, r2
  2e0252:	6b40      	ldr	r0, [r0, #52]
  2e0254:	311f      	adds	r1, #31
  2e0256:	009b      	lsls	r3, r3, #2
  2e0258:	0949      	lsrs	r1, r1, #5
  2e025a:	18c3      	adds	r3, r0, r3
  2e025c:	0089      	lsls	r1, r1, #2
  2e025e:	1859      	adds	r1, r3, r1
  2e0260:	428b      	cmp	r3, r1
  2e0262:	d0bb      	beq.n	2e01dc <_ZN14CStreamTexture14loadPVRTextureERi+0x394>
  2e0264:	2201      	movs	r2, #1
  2e0266:	4252      	negs	r2, r2
  2e0268:	c304      	stmia	r3!, {r2}
  2e026a:	4299      	cmp	r1, r3
  2e026c:	d1fc      	bne.n	2e0268 <_ZN14CStreamTexture14loadPVRTextureERi+0x420>
  2e026e:	e7b5      	b.n	2e01dc <_ZN14CStreamTexture14loadPVRTextureERi+0x394>
  2e0270:	4f4a      	ldr	r7, [pc, #296]	(2e039c <_ZN14CStreamTexture14loadPVRTextureERi+0x554>)
  2e0272:	200d      	movs	r0, #13
  2e0274:	59e2      	ldr	r2, [r4, r7]
  2e0276:	6811      	ldr	r1, [r2, #0]
  2e0278:	9301      	str	r3, [sp, #4]
  2e027a:	2380      	movs	r3, #128
  2e027c:	00db      	lsls	r3, r3, #3
  2e027e:	9302      	str	r3, [sp, #8]
  2e0280:	9303      	str	r3, [sp, #12]
  2e0282:	2301      	movs	r3, #1
  2e0284:	3112      	adds	r1, #18
  2e0286:	9304      	str	r3, [sp, #16]
  2e0288:	2200      	movs	r2, #0
  2e028a:	230d      	movs	r3, #13
  2e028c:	9100      	str	r1, [sp, #0]
  2e028e:	f170 fe1f 	bl	450ed0 <_ZN6glitch5video12pixel_format7convertENS0_14E_PIXEL_FORMATEPKvjS2_Pvjjjb>
  2e0292:	e727      	b.n	2e00e4 <_ZN14CStreamTexture14loadPVRTextureERi+0x29c>
  2e0294:	6d6c      	ldr	r4, [r5, #84]
  2e0296:	2106      	movs	r1, #6
  2e0298:	2200      	movs	r2, #0
  2e029a:	6860      	ldr	r0, [r4, #4]
  2e029c:	f159 f83c 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e02a0:	2201      	movs	r2, #1
  2e02a2:	ab12      	add	r3, sp, #72
  2e02a4:	4252      	negs	r2, r2
  2e02a6:	701a      	strb	r2, [r3, #0]
  2e02a8:	705a      	strb	r2, [r3, #1]
  2e02aa:	709a      	strb	r2, [r3, #2]
  2e02ac:	70da      	strb	r2, [r3, #3]
  2e02ae:	1c01      	adds	r1, r0, #0
  2e02b0:	2200      	movs	r2, #0
  2e02b2:	1c20      	adds	r0, r4, #0
  2e02b4:	f153 fd4a 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2e02b8:	6d6c      	ldr	r4, [r5, #84]
  2e02ba:	210a      	movs	r1, #10
  2e02bc:	2200      	movs	r2, #0
  2e02be:	6860      	ldr	r0, [r4, #4]
  2e02c0:	f159 f82a 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e02c4:	23fc      	movs	r3, #252
  2e02c6:	059b      	lsls	r3, r3, #22
  2e02c8:	1c01      	adds	r1, r0, #0
  2e02ca:	9311      	str	r3, [sp, #68]
  2e02cc:	1c20      	adds	r0, r4, #0
  2e02ce:	2200      	movs	r2, #0
  2e02d0:	ab11      	add	r3, sp, #68
  2e02d2:	f153 fc61 	bl	433b98 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  2e02d6:	e6d6      	b.n	2e0086 <_ZN14CStreamTexture14loadPVRTextureERi+0x23e>
  2e02d8:	4f30      	ldr	r7, [pc, #192]	(2e039c <_ZN14CStreamTexture14loadPVRTextureERi+0x554>)
  2e02da:	59e7      	ldr	r7, [r4, r7]
  2e02dc:	683e      	ldr	r6, [r7, #0]
  2e02de:	f7ff fb15 	bl	2df90c <_Z10UseMipMapsv>
  2e02e2:	220a      	movs	r2, #10
  2e02e4:	1e43      	subs	r3, r0, #1
  2e02e6:	4198      	sbcs	r0, r3
  2e02e8:	4240      	negs	r0, r0
  2e02ea:	1c13      	adds	r3, r2, #0
  2e02ec:	aa0e      	add	r2, sp, #56
  2e02ee:	4691      	mov	r9, r2
  2e02f0:	4003      	ands	r3, r0
  2e02f2:	68b2      	ldr	r2, [r6, #8]
  2e02f4:	469a      	mov	sl, r3
  2e02f6:	492b      	ldr	r1, [pc, #172]	(2e03a4 <_ZN14CStreamTexture14loadPVRTextureERi+0x55c>)
  2e02f8:	6873      	ldr	r3, [r6, #4]
  2e02fa:	920e      	str	r2, [sp, #56]
  2e02fc:	464a      	mov	r2, r9
  2e02fe:	6053      	str	r3, [r2, #4]
  2e0300:	1861      	adds	r1, r4, r1
  2e0302:	22fc      	movs	r2, #252
  2e0304:	2301      	movs	r3, #1
  2e0306:	202c      	movs	r0, #44
  2e0308:	f7a1 f90a 	bl	281520 <_Z11CustomAllocjPKcii>
  2e030c:	6baa      	ldr	r2, [r5, #56]
  2e030e:	683b      	ldr	r3, [r7, #0]
  2e0310:	6e69      	ldr	r1, [r5, #100]
  2e0312:	3a34      	subs	r2, #52
  2e0314:	9200      	str	r2, [sp, #0]
  2e0316:	2201      	movs	r2, #1
  2e0318:	9202      	str	r2, [sp, #8]
  2e031a:	4642      	mov	r2, r8
  2e031c:	4657      	mov	r7, sl
  2e031e:	9203      	str	r2, [sp, #12]
  2e0320:	3334      	adds	r3, #52
  2e0322:	464a      	mov	r2, r9
  2e0324:	1c06      	adds	r6, r0, #0
  2e0326:	9701      	str	r7, [sp, #4]
  2e0328:	f177 fad8 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e032c:	e60b      	b.n	2dff46 <_ZN14CStreamTexture14loadPVRTextureERi+0xfe>
  2e032e:	4f1b      	ldr	r7, [pc, #108]	(2e039c <_ZN14CStreamTexture14loadPVRTextureERi+0x554>)
  2e0330:	59e7      	ldr	r7, [r4, r7]
  2e0332:	683b      	ldr	r3, [r7, #0]
  2e0334:	785e      	ldrb	r6, [r3, #1]
  2e0336:	781a      	ldrb	r2, [r3, #0]
  2e0338:	0236      	lsls	r6, r6, #8
  2e033a:	4316      	orrs	r6, r2
  2e033c:	78da      	ldrb	r2, [r3, #3]
  2e033e:	789b      	ldrb	r3, [r3, #2]
  2e0340:	0212      	lsls	r2, r2, #8
  2e0342:	431a      	orrs	r2, r3
  2e0344:	4693      	mov	fp, r2
  2e0346:	f7ff fae1 	bl	2df90c <_Z10UseMipMapsv>
  2e034a:	230a      	movs	r3, #10
  2e034c:	4698      	mov	r8, r3
  2e034e:	1e43      	subs	r3, r0, #1
  2e0350:	4198      	sbcs	r0, r3
  2e0352:	4240      	negs	r0, r0
  2e0354:	4642      	mov	r2, r8
  2e0356:	4002      	ands	r2, r0
  2e0358:	4912      	ldr	r1, [pc, #72]	(2e03a4 <_ZN14CStreamTexture14loadPVRTextureERi+0x55c>)
  2e035a:	ab0c      	add	r3, sp, #48
  2e035c:	4690      	mov	r8, r2
  2e035e:	465a      	mov	r2, fp
  2e0360:	605a      	str	r2, [r3, #4]
  2e0362:	2288      	movs	r2, #136
  2e0364:	4699      	mov	r9, r3
  2e0366:	1861      	adds	r1, r4, r1
  2e0368:	0052      	lsls	r2, r2, #1
  2e036a:	2301      	movs	r3, #1
  2e036c:	202c      	movs	r0, #44
  2e036e:	960c      	str	r6, [sp, #48]
  2e0370:	f7a1 f8d6 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0374:	6baa      	ldr	r2, [r5, #56]
  2e0376:	683b      	ldr	r3, [r7, #0]
  2e0378:	6e69      	ldr	r1, [r5, #100]
  2e037a:	3a0c      	subs	r2, #12
  2e037c:	9200      	str	r2, [sp, #0]
  2e037e:	2201      	movs	r2, #1
  2e0380:	9202      	str	r2, [sp, #8]
  2e0382:	4652      	mov	r2, sl
  2e0384:	4647      	mov	r7, r8
  2e0386:	9203      	str	r2, [sp, #12]
  2e0388:	330c      	adds	r3, #12
  2e038a:	464a      	mov	r2, r9
  2e038c:	1c06      	adds	r6, r0, #0
  2e038e:	9701      	str	r7, [sp, #4]
  2e0390:	f177 faa4 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e0394:	e5d7      	b.n	2dff46 <_ZN14CStreamTexture14loadPVRTextureERi+0xfe>
  2e0396:	46c0      	nop			(mov r8, r8)
  2e0398:	00001eec 	.word	0x00001eec
  2e039c:	00002b2c 	.word	0x00002b2c
  2e03a0:	00000b24 	.word	0x00000b24
  2e03a4:	fff47a24 	.word	0xfff47a24
