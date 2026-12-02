/* _Z22ReportStreamedTexturesv
 * ReportStreamedTextures()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66362
 * Address: 0x002dfb95  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ReportStreamedTextures
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66362
 * Status: analysis listing
 */

002dfb94 <_Z22ReportStreamedTexturesv>:
  2dfb94:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dfb96:	465f      	mov	r7, fp
  2dfb98:	4656      	mov	r6, sl
  2dfb9a:	464d      	mov	r5, r9
  2dfb9c:	4644      	mov	r4, r8
  2dfb9e:	b4f0      	push	{r4, r5, r6, r7}
  2dfba0:	4b27      	ldr	r3, [pc, #156]	(2dfc40 <_Z22ReportStreamedTexturesv+0xac>)
  2dfba2:	b083      	sub	sp, #12
  2dfba4:	4699      	mov	r9, r3
  2dfba6:	4b27      	ldr	r3, [pc, #156]	(2dfc44 <_Z22ReportStreamedTexturesv+0xb0>)
  2dfba8:	44f9      	add	r9, pc
  2dfbaa:	469b      	mov	fp, r3
  2dfbac:	464b      	mov	r3, r9
  2dfbae:	445b      	add	r3, fp
  2dfbb0:	681a      	ldr	r2, [r3, #0]
  2dfbb2:	6813      	ldr	r3, [r2, #0]
  2dfbb4:	6852      	ldr	r2, [r2, #4]
  2dfbb6:	1ad2      	subs	r2, r2, r3
  2dfbb8:	1092      	asrs	r2, r2, #2
  2dfbba:	2a00      	cmp	r2, #0
  2dfbbc:	d039      	beq.n	2dfc32 <_Z22ReportStreamedTexturesv+0x9e>
  2dfbbe:	2500      	movs	r5, #0
  2dfbc0:	ae01      	add	r6, sp, #4
  2dfbc2:	466f      	mov	r7, sp
  2dfbc4:	00aa      	lsls	r2, r5, #2
  2dfbc6:	58d4      	ldr	r4, [r2, r3]
  2dfbc8:	6ca3      	ldr	r3, [r4, #72]
  2dfbca:	2b00      	cmp	r3, #0
  2dfbcc:	d027      	beq.n	2dfc1e <_Z22ReportStreamedTexturesv+0x8a>
  2dfbce:	6d23      	ldr	r3, [r4, #80]
  2dfbd0:	2102      	movs	r1, #2
  2dfbd2:	2200      	movs	r2, #0
  2dfbd4:	6858      	ldr	r0, [r3, #4]
  2dfbd6:	f159 fb9f 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dfbda:	6d63      	ldr	r3, [r4, #84]
  2dfbdc:	4682      	mov	sl, r0
  2dfbde:	2102      	movs	r1, #2
  2dfbe0:	6858      	ldr	r0, [r3, #4]
  2dfbe2:	2200      	movs	r2, #0
  2dfbe4:	f159 fb98 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dfbe8:	2300      	movs	r3, #0
  2dfbea:	6033      	str	r3, [r6, #0]
  2dfbec:	4698      	mov	r8, r3
  2dfbee:	4651      	mov	r1, sl
  2dfbf0:	2200      	movs	r2, #0
  2dfbf2:	1c33      	adds	r3, r6, #0
  2dfbf4:	6d20      	ldr	r0, [r4, #80]
  2dfbf6:	f158 f973 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  2dfbfa:	4643      	mov	r3, r8
  2dfbfc:	603b      	str	r3, [r7, #0]
  2dfbfe:	6d20      	ldr	r0, [r4, #80]
  2dfc00:	4651      	mov	r1, sl
  2dfc02:	2200      	movs	r2, #0
  2dfc04:	466b      	mov	r3, sp
  2dfc06:	f158 f96b 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  2dfc0a:	6838      	ldr	r0, [r7, #0]
  2dfc0c:	2800      	cmp	r0, #0
  2dfc0e:	d001      	beq.n	2dfc14 <_Z22ReportStreamedTexturesv+0x80>
  2dfc10:	f7a2 fa6c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dfc14:	6830      	ldr	r0, [r6, #0]
  2dfc16:	2800      	cmp	r0, #0
  2dfc18:	d001      	beq.n	2dfc1e <_Z22ReportStreamedTexturesv+0x8a>
  2dfc1a:	f7a2 fa67 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dfc1e:	464b      	mov	r3, r9
  2dfc20:	445b      	add	r3, fp
  2dfc22:	681a      	ldr	r2, [r3, #0]
  2dfc24:	3501      	adds	r5, #1
  2dfc26:	6813      	ldr	r3, [r2, #0]
  2dfc28:	6852      	ldr	r2, [r2, #4]
  2dfc2a:	1ad2      	subs	r2, r2, r3
  2dfc2c:	1092      	asrs	r2, r2, #2
  2dfc2e:	4295      	cmp	r5, r2
  2dfc30:	d3c8      	bcc.n	2dfbc4 <_Z22ReportStreamedTexturesv+0x30>
  2dfc32:	b003      	add	sp, #12
  2dfc34:	bc3c      	pop	{r2, r3, r4, r5}
  2dfc36:	4690      	mov	r8, r2
  2dfc38:	4699      	mov	r9, r3
  2dfc3a:	46a2      	mov	sl, r4
  2dfc3c:	46ab      	mov	fp, r5
  2dfc3e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dfc40:	00393fdc 	.word	0x00393fdc
  2dfc44:	0000206c 	.word	0x0000206c
