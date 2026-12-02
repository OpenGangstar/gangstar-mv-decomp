/* _ZN7MiniMapD1Ev
 * MiniMap::~MiniMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51699
 * Address: 0x002bbd55  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51699
 * Status: analysis listing
 */

002bbd54 <_ZN7MiniMapD1Ev>:
  2bbd54:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bbd56:	4647      	mov	r7, r8
  2bbd58:	b480      	push	{r7}
  2bbd5a:	4a22      	ldr	r2, [pc, #136]	(2bbde4 <_ZN7MiniMapD1Ev+0x90>)
  2bbd5c:	4b22      	ldr	r3, [pc, #136]	(2bbde8 <_ZN7MiniMapD1Ev+0x94>)
  2bbd5e:	1c06      	adds	r6, r0, #0
  2bbd60:	4690      	mov	r8, r2
  2bbd62:	44f8      	add	r8, pc
  2bbd64:	4642      	mov	r2, r8
  2bbd66:	58d3      	ldr	r3, [r2, r3]
  2bbd68:	1c07      	adds	r7, r0, #0
  2bbd6a:	6dc4      	ldr	r4, [r0, #92]
  2bbd6c:	1c1a      	adds	r2, r3, #0
  2bbd6e:	3208      	adds	r2, #8
  2bbd70:	6002      	str	r2, [r0, #0]
  2bbd72:	3370      	adds	r3, #112
  2bbd74:	324c      	adds	r2, #76
  2bbd76:	6042      	str	r2, [r0, #4]
  2bbd78:	6083      	str	r3, [r0, #8]
  2bbd7a:	365c      	adds	r6, #92
  2bbd7c:	e011      	b.n	2bbda2 <_ZN7MiniMapD1Ev+0x4e>
  2bbd7e:	68e5      	ldr	r5, [r4, #12]
  2bbd80:	2d00      	cmp	r5, #0
  2bbd82:	d005      	beq.n	2bbd90 <_ZN7MiniMapD1Ev+0x3c>
  2bbd84:	1c28      	adds	r0, r5, #0
  2bbd86:	f0a7 f997 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bbd8a:	1c28      	adds	r0, r5, #0
  2bbd8c:	f7c5 fb4a 	bl	281424 <_ZdlPv>
  2bbd90:	6823      	ldr	r3, [r4, #0]
  2bbd92:	6862      	ldr	r2, [r4, #4]
  2bbd94:	1c20      	adds	r0, r4, #0
  2bbd96:	2100      	movs	r1, #0
  2bbd98:	6013      	str	r3, [r2, #0]
  2bbd9a:	605a      	str	r2, [r3, #4]
  2bbd9c:	f7c5 fb0c 	bl	2813b8 <_Z10CustomFreePvi>
  2bbda0:	6824      	ldr	r4, [r4, #0]
  2bbda2:	42a6      	cmp	r6, r4
  2bbda4:	d1eb      	bne.n	2bbd7e <_ZN7MiniMapD1Ev+0x2a>
  2bbda6:	6df8      	ldr	r0, [r7, #92]
  2bbda8:	4286      	cmp	r6, r0
  2bbdaa:	d101      	bne.n	2bbdb0 <_ZN7MiniMapD1Ev+0x5c>
  2bbdac:	e006      	b.n	2bbdbc <_ZN7MiniMapD1Ev+0x68>
  2bbdae:	1c20      	adds	r0, r4, #0
  2bbdb0:	6804      	ldr	r4, [r0, #0]
  2bbdb2:	2100      	movs	r1, #0
  2bbdb4:	f7c5 fb00 	bl	2813b8 <_Z10CustomFreePvi>
  2bbdb8:	42a6      	cmp	r6, r4
  2bbdba:	d1f8      	bne.n	2bbdae <_ZN7MiniMapD1Ev+0x5a>
  2bbdbc:	4b0b      	ldr	r3, [pc, #44]	(2bbdec <_ZN7MiniMapD1Ev+0x98>)
  2bbdbe:	4642      	mov	r2, r8
  2bbdc0:	65fe      	str	r6, [r7, #92]
  2bbdc2:	58d3      	ldr	r3, [r2, r3]
  2bbdc4:	663e      	str	r6, [r7, #96]
  2bbdc6:	1c38      	adds	r0, r7, #0
  2bbdc8:	1c1a      	adds	r2, r3, #0
  2bbdca:	3208      	adds	r2, #8
  2bbdcc:	603a      	str	r2, [r7, #0]
  2bbdce:	3370      	adds	r3, #112
  2bbdd0:	324c      	adds	r2, #76
  2bbdd2:	607a      	str	r2, [r7, #4]
  2bbdd4:	60bb      	str	r3, [r7, #8]
  2bbdd6:	f7fe fd35 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bbdda:	1c38      	adds	r0, r7, #0
  2bbddc:	bc04      	pop	{r2}
  2bbdde:	4690      	mov	r8, r2
  2bbde0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bbde2:	46c0      	nop			(mov r8, r8)
  2bbde4:	003b7e22 	.word	0x003b7e22
  2bbde8:	00000c94 	.word	0x00000c94
  2bbdec:	0000329c 	.word	0x0000329c
