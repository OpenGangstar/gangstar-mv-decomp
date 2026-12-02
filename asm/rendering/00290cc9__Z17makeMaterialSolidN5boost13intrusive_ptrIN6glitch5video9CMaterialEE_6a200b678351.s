/* _Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61663
 * Address: 0x00290cc9  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:makeMaterialSolid
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61663
 * Status: analysis listing
 */

00290cc8 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  290cc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  290cca:	b097      	sub	sp, #92
  290ccc:	1c06      	adds	r6, r0, #0
  290cce:	f7f1 fb9b 	bl	282408 <_ZN11Application11GetInstanceEv>
  290cd2:	4b1b      	ldr	r3, [pc, #108]	(290d40 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x78>)
  290cd4:	ac02      	add	r4, sp, #8
  290cd6:	4d1b      	ldr	r5, [pc, #108]	(290d44 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7c>)
  290cd8:	58c3      	ldr	r3, [r0, r3]
  290cda:	1c20      	adds	r0, r4, #0
  290cdc:	447d      	add	r5, pc
  290cde:	691a      	ldr	r2, [r3, #16]
  290ce0:	23d8      	movs	r3, #216
  290ce2:	58d7      	ldr	r7, [r2, r3]
  290ce4:	2314      	movs	r3, #20
  290ce6:	9315      	str	r3, [sp, #84]
  290ce8:	f1d8 f8fe 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  290cec:	a806      	add	r0, sp, #24
  290cee:	f1d8 f8fb 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  290cf2:	a80a      	add	r0, sp, #40
  290cf4:	f1d8 f8f8 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  290cf8:	a80e      	add	r0, sp, #56
  290cfa:	f1d8 f8f5 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  290cfe:	2308      	movs	r3, #8
  290d00:	1c20      	adds	r0, r4, #0
  290d02:	2101      	movs	r1, #1
  290d04:	6423      	str	r3, [r4, #64]
  290d06:	f1d7 ffc5 	bl	468c94 <_ZN6glitch5video27SFixedGLShaderFragmentState18setActiveUnitCountEh>
  290d0a:	4a0f      	ldr	r2, [pc, #60]	(290d48 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x80>)
  290d0c:	ab15      	add	r3, sp, #84
  290d0e:	a814      	add	r0, sp, #80
  290d10:	18aa      	adds	r2, r5, r2
  290d12:	1c39      	adds	r1, r7, #0
  290d14:	9400      	str	r4, [sp, #0]
  290d16:	f1d7 fed7 	bl	468ac8 <_ZN6glitch5video21CFixedGLShaderManager12createShaderEPKcRKNS0_25SFixedGLShaderVertexStateERKNS0_27SFixedGLShaderFragmentStateE>
  290d1a:	6833      	ldr	r3, [r6, #0]
  290d1c:	685b      	ldr	r3, [r3, #4]
  290d1e:	9313      	str	r3, [sp, #76]
  290d20:	2b00      	cmp	r3, #0
  290d22:	d002      	beq.n	290d2a <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x62>
  290d24:	681a      	ldr	r2, [r3, #0]
  290d26:	3201      	adds	r2, #1
  290d28:	601a      	str	r2, [r3, #0]
  290d2a:	a813      	add	r0, sp, #76
  290d2c:	f7f2 fec8 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  290d30:	9814      	ldr	r0, [sp, #80]
  290d32:	2800      	cmp	r0, #0
  290d34:	d001      	beq.n	290d3a <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x72>
  290d36:	f7f1 f9d9 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  290d3a:	b017      	add	sp, #92
  290d3c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290d3e:	46c0      	nop			(mov r8, r8)
  290d40:	000179bc 	.word	0x000179bc
  290d44:	003e2ea8 	.word	0x003e2ea8
  290d48:	fff4488c 	.word	0xfff4488c
