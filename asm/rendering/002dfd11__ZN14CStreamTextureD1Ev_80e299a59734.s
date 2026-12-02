/* _ZN14CStreamTextureD1Ev
 * CStreamTexture::~CStreamTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58531
 * Address: 0x002dfd11  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58531
 * Status: analysis listing
 */

002dfd10 <_ZN14CStreamTextureD1Ev>:
  2dfd10:	b570      	push	{r4, r5, r6, lr}
  2dfd12:	4c23      	ldr	r4, [pc, #140]	(2dfda0 <_ZN14CStreamTextureD1Ev+0x90>)
  2dfd14:	4e23      	ldr	r6, [pc, #140]	(2dfda4 <_ZN14CStreamTextureD1Ev+0x94>)
  2dfd16:	1c05      	adds	r5, r0, #0
  2dfd18:	447c      	add	r4, pc
  2dfd1a:	59a3      	ldr	r3, [r4, r6]
  2dfd1c:	6818      	ldr	r0, [r3, #0]
  2dfd1e:	2800      	cmp	r0, #0
  2dfd20:	d001      	beq.n	2dfd26 <_ZN14CStreamTextureD1Ev+0x16>
  2dfd22:	f7a1 fb79 	bl	281418 <_ZdaPv>
  2dfd26:	59a3      	ldr	r3, [r4, r6]
  2dfd28:	4e1f      	ldr	r6, [pc, #124]	(2dfda8 <_ZN14CStreamTextureD1Ev+0x98>)
  2dfd2a:	2200      	movs	r2, #0
  2dfd2c:	601a      	str	r2, [r3, #0]
  2dfd2e:	59a3      	ldr	r3, [r4, r6]
  2dfd30:	6818      	ldr	r0, [r3, #0]
  2dfd32:	2800      	cmp	r0, #0
  2dfd34:	d001      	beq.n	2dfd3a <_ZN14CStreamTextureD1Ev+0x2a>
  2dfd36:	f7a1 fb6f 	bl	281418 <_ZdaPv>
  2dfd3a:	59a3      	ldr	r3, [r4, r6]
  2dfd3c:	2200      	movs	r2, #0
  2dfd3e:	1c28      	adds	r0, r5, #0
  2dfd40:	601a      	str	r2, [r3, #0]
  2dfd42:	3054      	adds	r0, #84
  2dfd44:	f7a3 ff3e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dfd48:	1c28      	adds	r0, r5, #0
  2dfd4a:	3050      	adds	r0, #80
  2dfd4c:	f7a3 ff3a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dfd50:	1d2b      	adds	r3, r5, #4
  2dfd52:	d01c      	beq.n	2dfd8e <_ZN14CStreamTextureD1Ev+0x7e>
  2dfd54:	1c2c      	adds	r4, r5, #0
  2dfd56:	341c      	adds	r4, #28
  2dfd58:	6961      	ldr	r1, [r4, #20]
  2dfd5a:	1c2b      	adds	r3, r5, #0
  2dfd5c:	332c      	adds	r3, #44
  2dfd5e:	4299      	cmp	r1, r3
  2dfd60:	d007      	beq.n	2dfd72 <_ZN14CStreamTextureD1Ev+0x62>
  2dfd62:	69e8      	ldr	r0, [r5, #28]
  2dfd64:	2800      	cmp	r0, #0
  2dfd66:	d004      	beq.n	2dfd72 <_ZN14CStreamTextureD1Ev+0x62>
  2dfd68:	1a09      	subs	r1, r1, r0
  2dfd6a:	2980      	cmp	r1, #128
  2dfd6c:	d814      	bhi.n	2dfd98 <_ZN14CStreamTextureD1Ev+0x88>
  2dfd6e:	f2c6 fae9 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2dfd72:	1c23      	adds	r3, r4, #0
  2dfd74:	3b18      	subs	r3, #24
  2dfd76:	6959      	ldr	r1, [r3, #20]
  2dfd78:	3c08      	subs	r4, #8
  2dfd7a:	42a1      	cmp	r1, r4
  2dfd7c:	d007      	beq.n	2dfd8e <_ZN14CStreamTextureD1Ev+0x7e>
  2dfd7e:	6818      	ldr	r0, [r3, #0]
  2dfd80:	2800      	cmp	r0, #0
  2dfd82:	d004      	beq.n	2dfd8e <_ZN14CStreamTextureD1Ev+0x7e>
  2dfd84:	1a09      	subs	r1, r1, r0
  2dfd86:	2980      	cmp	r1, #128
  2dfd88:	d803      	bhi.n	2dfd92 <_ZN14CStreamTextureD1Ev+0x82>
  2dfd8a:	f2c6 fadb 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2dfd8e:	1c28      	adds	r0, r5, #0
  2dfd90:	bd70      	pop	{r4, r5, r6, pc}
  2dfd92:	f7a1 fb47 	bl	281424 <_ZdlPv>
  2dfd96:	e7fa      	b.n	2dfd8e <_ZN14CStreamTextureD1Ev+0x7e>
  2dfd98:	f7a1 fb44 	bl	281424 <_ZdlPv>
  2dfd9c:	e7e9      	b.n	2dfd72 <_ZN14CStreamTextureD1Ev+0x62>
  2dfd9e:	46c0      	nop			(mov r8, r8)
  2dfda0:	00393e6c 	.word	0x00393e6c
  2dfda4:	00003410 	.word	0x00003410
  2dfda8:	00002b2c 	.word	0x00002b2c
