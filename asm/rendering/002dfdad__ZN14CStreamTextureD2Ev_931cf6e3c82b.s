/* _ZN14CStreamTextureD2Ev
 * CStreamTexture::~CStreamTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62416
 * Address: 0x002dfdad  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62416
 * Status: analysis listing
 */

002dfdac <_ZN14CStreamTextureD2Ev>:
  2dfdac:	b570      	push	{r4, r5, r6, lr}
  2dfdae:	4c23      	ldr	r4, [pc, #140]	(2dfe3c <_ZN14CStreamTextureD2Ev+0x90>)
  2dfdb0:	4e23      	ldr	r6, [pc, #140]	(2dfe40 <_ZN14CStreamTextureD2Ev+0x94>)
  2dfdb2:	1c05      	adds	r5, r0, #0
  2dfdb4:	447c      	add	r4, pc
  2dfdb6:	59a3      	ldr	r3, [r4, r6]
  2dfdb8:	6818      	ldr	r0, [r3, #0]
  2dfdba:	2800      	cmp	r0, #0
  2dfdbc:	d001      	beq.n	2dfdc2 <_ZN14CStreamTextureD2Ev+0x16>
  2dfdbe:	f7a1 fb2b 	bl	281418 <_ZdaPv>
  2dfdc2:	59a3      	ldr	r3, [r4, r6]
  2dfdc4:	4e1f      	ldr	r6, [pc, #124]	(2dfe44 <_ZN14CStreamTextureD2Ev+0x98>)
  2dfdc6:	2200      	movs	r2, #0
  2dfdc8:	601a      	str	r2, [r3, #0]
  2dfdca:	59a3      	ldr	r3, [r4, r6]
  2dfdcc:	6818      	ldr	r0, [r3, #0]
  2dfdce:	2800      	cmp	r0, #0
  2dfdd0:	d001      	beq.n	2dfdd6 <_ZN14CStreamTextureD2Ev+0x2a>
  2dfdd2:	f7a1 fb21 	bl	281418 <_ZdaPv>
  2dfdd6:	59a3      	ldr	r3, [r4, r6]
  2dfdd8:	2200      	movs	r2, #0
  2dfdda:	1c28      	adds	r0, r5, #0
  2dfddc:	601a      	str	r2, [r3, #0]
  2dfdde:	3054      	adds	r0, #84
  2dfde0:	f7a3 fef0 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dfde4:	1c28      	adds	r0, r5, #0
  2dfde6:	3050      	adds	r0, #80
  2dfde8:	f7a3 feec 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dfdec:	1d2b      	adds	r3, r5, #4
  2dfdee:	d01c      	beq.n	2dfe2a <_ZN14CStreamTextureD2Ev+0x7e>
  2dfdf0:	1c2c      	adds	r4, r5, #0
  2dfdf2:	341c      	adds	r4, #28
  2dfdf4:	6961      	ldr	r1, [r4, #20]
  2dfdf6:	1c2b      	adds	r3, r5, #0
  2dfdf8:	332c      	adds	r3, #44
  2dfdfa:	4299      	cmp	r1, r3
  2dfdfc:	d007      	beq.n	2dfe0e <_ZN14CStreamTextureD2Ev+0x62>
  2dfdfe:	69e8      	ldr	r0, [r5, #28]
  2dfe00:	2800      	cmp	r0, #0
  2dfe02:	d004      	beq.n	2dfe0e <_ZN14CStreamTextureD2Ev+0x62>
  2dfe04:	1a09      	subs	r1, r1, r0
  2dfe06:	2980      	cmp	r1, #128
  2dfe08:	d814      	bhi.n	2dfe34 <_ZN14CStreamTextureD2Ev+0x88>
  2dfe0a:	f2c6 fa9b 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2dfe0e:	1c23      	adds	r3, r4, #0
  2dfe10:	3b18      	subs	r3, #24
  2dfe12:	6959      	ldr	r1, [r3, #20]
  2dfe14:	3c08      	subs	r4, #8
  2dfe16:	42a1      	cmp	r1, r4
  2dfe18:	d007      	beq.n	2dfe2a <_ZN14CStreamTextureD2Ev+0x7e>
  2dfe1a:	6818      	ldr	r0, [r3, #0]
  2dfe1c:	2800      	cmp	r0, #0
  2dfe1e:	d004      	beq.n	2dfe2a <_ZN14CStreamTextureD2Ev+0x7e>
  2dfe20:	1a09      	subs	r1, r1, r0
  2dfe22:	2980      	cmp	r1, #128
  2dfe24:	d803      	bhi.n	2dfe2e <_ZN14CStreamTextureD2Ev+0x82>
  2dfe26:	f2c6 fa8d 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2dfe2a:	1c28      	adds	r0, r5, #0
  2dfe2c:	bd70      	pop	{r4, r5, r6, pc}
  2dfe2e:	f7a1 faf9 	bl	281424 <_ZdlPv>
  2dfe32:	e7fa      	b.n	2dfe2a <_ZN14CStreamTextureD2Ev+0x7e>
  2dfe34:	f7a1 faf6 	bl	281424 <_ZdlPv>
  2dfe38:	e7e9      	b.n	2dfe0e <_ZN14CStreamTextureD2Ev+0x62>
  2dfe3a:	46c0      	nop			(mov r8, r8)
  2dfe3c:	00393dd0 	.word	0x00393dd0
  2dfe40:	00003410 	.word	0x00003410
  2dfe44:	00002b2c 	.word	0x00002b2c
