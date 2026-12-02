/* _ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij
 * GS3DStuff::ChangeMaterialType(glitch::collada::CMeshSceneNode*, int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71323
 * Address: 0x00290a65  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71323
 * Status: analysis listing
 */

00290a64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>:
  290a64:	b5f0      	push	{r4, r5, r6, r7, lr}
  290a66:	4657      	mov	r7, sl
  290a68:	464e      	mov	r6, r9
  290a6a:	4645      	mov	r5, r8
  290a6c:	b4e0      	push	{r5, r6, r7}
  290a6e:	b088      	sub	sp, #32
  290a70:	1c16      	adds	r6, r2, #0
  290a72:	1c04      	adds	r4, r0, #0
  290a74:	1c0f      	adds	r7, r1, #0
  290a76:	f7f1 fcc7 	bl	282408 <_ZN11Application11GetInstanceEv>
  290a7a:	4b4a      	ldr	r3, [pc, #296]	(290ba4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x140>)
  290a7c:	4d4a      	ldr	r5, [pc, #296]	(290ba8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x144>)
  290a7e:	0436      	lsls	r6, r6, #16
  290a80:	58c3      	ldr	r3, [r0, r3]
  290a82:	0c36      	lsrs	r6, r6, #16
  290a84:	447d      	add	r5, pc
  290a86:	691a      	ldr	r2, [r3, #16]
  290a88:	23dc      	movs	r3, #220
  290a8a:	58d3      	ldr	r3, [r2, r3]
  290a8c:	699a      	ldr	r2, [r3, #24]
  290a8e:	69db      	ldr	r3, [r3, #28]
  290a90:	1a9b      	subs	r3, r3, r2
  290a92:	10db      	asrs	r3, r3, #3
  290a94:	429e      	cmp	r6, r3
  290a96:	d200      	bcs.n	290a9a <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x36>
  290a98:	e081      	b.n	290b9e <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x13a>
  290a9a:	4b44      	ldr	r3, [pc, #272]	(290bac <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x148>)
  290a9c:	58ea      	ldr	r2, [r5, r3]
  290a9e:	6813      	ldr	r3, [r2, #0]
  290aa0:	9306      	str	r3, [sp, #24]
  290aa2:	2b00      	cmp	r3, #0
  290aa4:	d002      	beq.n	290aac <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x48>
  290aa6:	681a      	ldr	r2, [r3, #0]
  290aa8:	3201      	adds	r2, #1
  290aaa:	601a      	str	r2, [r3, #0]
  290aac:	ae06      	add	r6, sp, #24
  290aae:	ad07      	add	r5, sp, #28
  290ab0:	1c31      	adds	r1, r6, #0
  290ab2:	2200      	movs	r2, #0
  290ab4:	2300      	movs	r3, #0
  290ab6:	1c28      	adds	r0, r5, #0
  290ab8:	f1a6 fc22 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  290abc:	1c30      	adds	r0, r6, #0
  290abe:	f7f2 ffff 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  290ac2:	2300      	movs	r3, #0
  290ac4:	9305      	str	r3, [sp, #20]
  290ac6:	6823      	ldr	r3, [r4, #0]
  290ac8:	aa05      	add	r2, sp, #20
  290aca:	ae04      	add	r6, sp, #16
  290acc:	4691      	mov	r9, r2
  290ace:	2284      	movs	r2, #132
  290ad0:	589b      	ldr	r3, [r3, r2]
  290ad2:	1c30      	adds	r0, r6, #0
  290ad4:	1c21      	adds	r1, r4, #0
  290ad6:	4690      	mov	r8, r2
  290ad8:	1c3a      	adds	r2, r7, #0
  290ada:	4798      	blx	r3
  290adc:	9b04      	ldr	r3, [sp, #16]
  290ade:	2102      	movs	r1, #2
  290ae0:	2200      	movs	r2, #0
  290ae2:	6858      	ldr	r0, [r3, #4]
  290ae4:	f1a8 fc18 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  290ae8:	4682      	mov	sl, r0
  290aea:	1c30      	adds	r0, r6, #0
  290aec:	f7f3 f86a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  290af0:	4b2f      	ldr	r3, [pc, #188]	(290bb0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x14c>)
  290af2:	459a      	cmp	sl, r3
  290af4:	d01c      	beq.n	290b30 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0xcc>
  290af6:	6823      	ldr	r3, [r4, #0]
  290af8:	ae03      	add	r6, sp, #12
  290afa:	4642      	mov	r2, r8
  290afc:	589b      	ldr	r3, [r3, r2]
  290afe:	1c30      	adds	r0, r6, #0
  290b00:	1c21      	adds	r1, r4, #0
  290b02:	1c3a      	adds	r2, r7, #0
  290b04:	4798      	blx	r3
  290b06:	4651      	mov	r1, sl
  290b08:	2200      	movs	r2, #0
  290b0a:	464b      	mov	r3, r9
  290b0c:	9803      	ldr	r0, [sp, #12]
  290b0e:	f1a7 f9e7 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  290b12:	1c30      	adds	r0, r6, #0
  290b14:	f7f3 f856 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  290b18:	9b07      	ldr	r3, [sp, #28]
  290b1a:	2102      	movs	r1, #2
  290b1c:	2200      	movs	r2, #0
  290b1e:	6858      	ldr	r0, [r3, #4]
  290b20:	f1a8 fbfa 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  290b24:	2200      	movs	r2, #0
  290b26:	1c01      	adds	r1, r0, #0
  290b28:	464b      	mov	r3, r9
  290b2a:	9807      	ldr	r0, [sp, #28]
  290b2c:	f1a7 f996 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  290b30:	9e07      	ldr	r6, [sp, #28]
  290b32:	2106      	movs	r1, #6
  290b34:	2200      	movs	r2, #0
  290b36:	6870      	ldr	r0, [r6, #4]
  290b38:	f1a8 fbee 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  290b3c:	2201      	movs	r2, #1
  290b3e:	ab02      	add	r3, sp, #8
  290b40:	4252      	negs	r2, r2
  290b42:	1c01      	adds	r1, r0, #0
  290b44:	701a      	strb	r2, [r3, #0]
  290b46:	705a      	strb	r2, [r3, #1]
  290b48:	709a      	strb	r2, [r3, #2]
  290b4a:	70da      	strb	r2, [r3, #3]
  290b4c:	1c30      	adds	r0, r6, #0
  290b4e:	2200      	movs	r2, #0
  290b50:	f1a3 f8fc 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  290b54:	6822      	ldr	r2, [r4, #0]
  290b56:	23f8      	movs	r3, #248
  290b58:	a801      	add	r0, sp, #4
  290b5a:	58d3      	ldr	r3, [r2, r3]
  290b5c:	1c21      	adds	r1, r4, #0
  290b5e:	4798      	blx	r3
  290b60:	9801      	ldr	r0, [sp, #4]
  290b62:	1c39      	adds	r1, r7, #0
  290b64:	1c2a      	adds	r2, r5, #0
  290b66:	6803      	ldr	r3, [r0, #0]
  290b68:	6a1e      	ldr	r6, [r3, #32]
  290b6a:	2300      	movs	r3, #0
  290b6c:	9300      	str	r3, [sp, #0]
  290b6e:	466b      	mov	r3, sp
  290b70:	47b0      	blx	r6
  290b72:	4668      	mov	r0, sp
  290b74:	f7ff ff4e 	bl	290a14 <_ZN5boost13intrusive_ptrIN6glitch5video27CMaterialVertexAttributeMapEED1Ev>
  290b78:	9801      	ldr	r0, [sp, #4]
  290b7a:	2800      	cmp	r0, #0
  290b7c:	d001      	beq.n	290b82 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x11e>
  290b7e:	f7f1 fab5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  290b82:	9805      	ldr	r0, [sp, #20]
  290b84:	2800      	cmp	r0, #0
  290b86:	d001      	beq.n	290b8c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x128>
  290b88:	f7f1 fab0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  290b8c:	1c28      	adds	r0, r5, #0
  290b8e:	f7f3 f819 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  290b92:	b008      	add	sp, #32
  290b94:	bc1c      	pop	{r2, r3, r4}
  290b96:	4690      	mov	r8, r2
  290b98:	4699      	mov	r9, r3
  290b9a:	46a2      	mov	sl, r4
  290b9c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290b9e:	00f6      	lsls	r6, r6, #3
  290ba0:	1992      	adds	r2, r2, r6
  290ba2:	e77c      	b.n	290a9e <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x3a>
  290ba4:	000179bc 	.word	0x000179bc
  290ba8:	003e3100 	.word	0x003e3100
  290bac:	00002380 	.word	0x00002380
  290bb0:	0000ffff 	.word	0x0000ffff
