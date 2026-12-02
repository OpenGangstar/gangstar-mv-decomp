/* _ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE
 * GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>&, boost::intrusive_ptr<glitch::video::ITexture>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65680
 * Address: 0x00290a39  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65680
 * Status: analysis listing
 */

00290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>:
  290a38:	b570      	push	{r4, r5, r6, lr}
  290a3a:	6803      	ldr	r3, [r0, #0]
  290a3c:	1c04      	adds	r4, r0, #0
  290a3e:	1c0d      	adds	r5, r1, #0
  290a40:	6858      	ldr	r0, [r3, #4]
  290a42:	2102      	movs	r1, #2
  290a44:	2200      	movs	r2, #0
  290a46:	f1a8 fc67 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  290a4a:	4b05      	ldr	r3, [pc, #20]	(290a60 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x28>)
  290a4c:	1c01      	adds	r1, r0, #0
  290a4e:	4298      	cmp	r0, r3
  290a50:	d004      	beq.n	290a5c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x24>
  290a52:	6820      	ldr	r0, [r4, #0]
  290a54:	2200      	movs	r2, #0
  290a56:	1c2b      	adds	r3, r5, #0
  290a58:	f1a7 fa00 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  290a5c:	bd70      	pop	{r4, r5, r6, pc}
  290a5e:	46c0      	nop			(mov r8, r8)
  290a60:	0000ffff 	.word	0x0000ffff
