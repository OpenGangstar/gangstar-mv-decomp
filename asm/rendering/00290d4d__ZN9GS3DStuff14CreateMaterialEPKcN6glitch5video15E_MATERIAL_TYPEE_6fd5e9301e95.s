/* _ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE
 * GS3DStuff::CreateMaterial(char const*, glitch::video::E_MATERIAL_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55720
 * Address: 0x00290d4d  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55720
 * Status: analysis listing
 */

00290d4c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE>:
  290d4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  290d4e:	b083      	sub	sp, #12
  290d50:	1c0f      	adds	r7, r1, #0
  290d52:	1c16      	adds	r6, r2, #0
  290d54:	1c04      	adds	r4, r0, #0
  290d56:	f7f1 fb57 	bl	282408 <_ZN11Application11GetInstanceEv>
  290d5a:	4b14      	ldr	r3, [pc, #80]	(290dac <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x60>)
  290d5c:	1c32      	adds	r2, r6, #0
  290d5e:	ae01      	add	r6, sp, #4
  290d60:	58c3      	ldr	r3, [r0, r3]
  290d62:	1c20      	adds	r0, r4, #0
  290d64:	691d      	ldr	r5, [r3, #16]
  290d66:	23dc      	movs	r3, #220
  290d68:	58e9      	ldr	r1, [r5, r3]
  290d6a:	f1af fa2d 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  290d6e:	23e0      	movs	r3, #224
  290d70:	58e9      	ldr	r1, [r5, r3]
  290d72:	1c30      	adds	r0, r6, #0
  290d74:	2300      	movs	r3, #0
  290d76:	1c3a      	adds	r2, r7, #0
  290d78:	f1b7 ff30 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  290d7c:	9b01      	ldr	r3, [sp, #4]
  290d7e:	2b00      	cmp	r3, #0
  290d80:	d010      	beq.n	290da4 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x58>
  290d82:	6823      	ldr	r3, [r4, #0]
  290d84:	2102      	movs	r1, #2
  290d86:	2200      	movs	r2, #0
  290d88:	6858      	ldr	r0, [r3, #4]
  290d8a:	f1a8 fac5 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  290d8e:	2200      	movs	r2, #0
  290d90:	1c01      	adds	r1, r0, #0
  290d92:	1c33      	adds	r3, r6, #0
  290d94:	6820      	ldr	r0, [r4, #0]
  290d96:	f1a7 f861 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  290d9a:	9801      	ldr	r0, [sp, #4]
  290d9c:	2800      	cmp	r0, #0
  290d9e:	d001      	beq.n	290da4 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x58>
  290da0:	f7f1 f9a4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  290da4:	b003      	add	sp, #12
  290da6:	1c20      	adds	r0, r4, #0
  290da8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290daa:	46c0      	nop			(mov r8, r8)
  290dac:	000179bc 	.word	0x000179bc
