/* _ZN7MiniMapD2Ev
 * MiniMap::~MiniMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60377
 * Address: 0x002bbe19  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60377
 * Status: analysis listing
 */

002bbe18 <_ZN7MiniMapD2Ev>:
  2bbe18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bbe1a:	4647      	mov	r7, r8
  2bbe1c:	b480      	push	{r7}
  2bbe1e:	4a22      	ldr	r2, [pc, #136]	(2bbea8 <_ZN7MiniMapD2Ev+0x90>)
  2bbe20:	4b22      	ldr	r3, [pc, #136]	(2bbeac <_ZN7MiniMapD2Ev+0x94>)
  2bbe22:	1c06      	adds	r6, r0, #0
  2bbe24:	4690      	mov	r8, r2
  2bbe26:	44f8      	add	r8, pc
  2bbe28:	4642      	mov	r2, r8
  2bbe2a:	58d3      	ldr	r3, [r2, r3]
  2bbe2c:	1c07      	adds	r7, r0, #0
  2bbe2e:	6dc4      	ldr	r4, [r0, #92]
  2bbe30:	1c1a      	adds	r2, r3, #0
  2bbe32:	3208      	adds	r2, #8
  2bbe34:	6002      	str	r2, [r0, #0]
  2bbe36:	3370      	adds	r3, #112
  2bbe38:	324c      	adds	r2, #76
  2bbe3a:	6042      	str	r2, [r0, #4]
  2bbe3c:	6083      	str	r3, [r0, #8]
  2bbe3e:	365c      	adds	r6, #92
  2bbe40:	e011      	b.n	2bbe66 <_ZN7MiniMapD2Ev+0x4e>
  2bbe42:	68e5      	ldr	r5, [r4, #12]
  2bbe44:	2d00      	cmp	r5, #0
  2bbe46:	d005      	beq.n	2bbe54 <_ZN7MiniMapD2Ev+0x3c>
  2bbe48:	1c28      	adds	r0, r5, #0
  2bbe4a:	f0a7 f935 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bbe4e:	1c28      	adds	r0, r5, #0
  2bbe50:	f7c5 fae8 	bl	281424 <_ZdlPv>
  2bbe54:	6823      	ldr	r3, [r4, #0]
  2bbe56:	6862      	ldr	r2, [r4, #4]
  2bbe58:	1c20      	adds	r0, r4, #0
  2bbe5a:	2100      	movs	r1, #0
  2bbe5c:	6013      	str	r3, [r2, #0]
  2bbe5e:	605a      	str	r2, [r3, #4]
  2bbe60:	f7c5 faaa 	bl	2813b8 <_Z10CustomFreePvi>
  2bbe64:	6824      	ldr	r4, [r4, #0]
  2bbe66:	42a6      	cmp	r6, r4
  2bbe68:	d1eb      	bne.n	2bbe42 <_ZN7MiniMapD2Ev+0x2a>
  2bbe6a:	6df8      	ldr	r0, [r7, #92]
  2bbe6c:	4286      	cmp	r6, r0
  2bbe6e:	d101      	bne.n	2bbe74 <_ZN7MiniMapD2Ev+0x5c>
  2bbe70:	e006      	b.n	2bbe80 <_ZN7MiniMapD2Ev+0x68>
  2bbe72:	1c20      	adds	r0, r4, #0
  2bbe74:	6804      	ldr	r4, [r0, #0]
  2bbe76:	2100      	movs	r1, #0
  2bbe78:	f7c5 fa9e 	bl	2813b8 <_Z10CustomFreePvi>
  2bbe7c:	42a6      	cmp	r6, r4
  2bbe7e:	d1f8      	bne.n	2bbe72 <_ZN7MiniMapD2Ev+0x5a>
  2bbe80:	4b0b      	ldr	r3, [pc, #44]	(2bbeb0 <_ZN7MiniMapD2Ev+0x98>)
  2bbe82:	4642      	mov	r2, r8
  2bbe84:	65fe      	str	r6, [r7, #92]
  2bbe86:	58d3      	ldr	r3, [r2, r3]
  2bbe88:	663e      	str	r6, [r7, #96]
  2bbe8a:	1c38      	adds	r0, r7, #0
  2bbe8c:	1c1a      	adds	r2, r3, #0
  2bbe8e:	3208      	adds	r2, #8
  2bbe90:	603a      	str	r2, [r7, #0]
  2bbe92:	3370      	adds	r3, #112
  2bbe94:	324c      	adds	r2, #76
  2bbe96:	607a      	str	r2, [r7, #4]
  2bbe98:	60bb      	str	r3, [r7, #8]
  2bbe9a:	f7fe fcd3 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bbe9e:	1c38      	adds	r0, r7, #0
  2bbea0:	bc04      	pop	{r2}
  2bbea2:	4690      	mov	r8, r2
  2bbea4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bbea6:	46c0      	nop			(mov r8, r8)
  2bbea8:	003b7d5e 	.word	0x003b7d5e
  2bbeac:	00000c94 	.word	0x00000c94
  2bbeb0:	0000329c 	.word	0x0000329c
