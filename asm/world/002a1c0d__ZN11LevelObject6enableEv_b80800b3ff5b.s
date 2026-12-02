/* _ZN11LevelObject6enableEv
 * LevelObject::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58676
 * Address: 0x002a1c0d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58676
 * Status: analysis listing
 */

002a1c0c <_ZN11LevelObject6enableEv>:
  2a1c0c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a1c0e:	8882      	ldrh	r2, [r0, #4]
  2a1c10:	4b1e      	ldr	r3, [pc, #120]	(2a1c8c <_ZN11LevelObject6enableEv+0x80>)
  2a1c12:	4d1f      	ldr	r5, [pc, #124]	(2a1c90 <_ZN11LevelObject6enableEv+0x84>)
  2a1c14:	1c04      	adds	r4, r0, #0
  2a1c16:	4013      	ands	r3, r2
  2a1c18:	8083      	strh	r3, [r0, #4]
  2a1c1a:	447d      	add	r5, pc
  2a1c1c:	f7fd fd80 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2a1c20:	2800      	cmp	r0, #0
  2a1c22:	d127      	bne.n	2a1c74 <_ZN11LevelObject6enableEv+0x68>
  2a1c24:	4e1b      	ldr	r6, [pc, #108]	(2a1c94 <_ZN11LevelObject6enableEv+0x88>)
  2a1c26:	88a2      	ldrh	r2, [r4, #4]
  2a1c28:	59ab      	ldr	r3, [r5, r6]
  2a1c2a:	681f      	ldr	r7, [r3, #0]
  2a1c2c:	2303      	movs	r3, #3
  2a1c2e:	4313      	orrs	r3, r2
  2a1c30:	80a3      	strh	r3, [r4, #4]
  2a1c32:	4b19      	ldr	r3, [pc, #100]	(2a1c98 <_ZN11LevelObject6enableEv+0x8c>)
  2a1c34:	58ea      	ldr	r2, [r5, r3]
  2a1c36:	2324      	movs	r3, #36
  2a1c38:	5ce3      	ldrb	r3, [r4, r3]
  2a1c3a:	5cd3      	ldrb	r3, [r2, r3]
  2a1c3c:	2bff      	cmp	r3, #255
  2a1c3e:	d020      	beq.n	2a1c82 <_ZN11LevelObject6enableEv+0x76>
  2a1c40:	6920      	ldr	r0, [r4, #16]
  2a1c42:	2800      	cmp	r0, #0
  2a1c44:	d017      	beq.n	2a1c76 <_ZN11LevelObject6enableEv+0x6a>
  2a1c46:	6803      	ldr	r3, [r0, #0]
  2a1c48:	2101      	movs	r1, #1
  2a1c4a:	6c9b      	ldr	r3, [r3, #72]
  2a1c4c:	4798      	blx	r3
  2a1c4e:	59ae      	ldr	r6, [r5, r6]
  2a1c50:	1c21      	adds	r1, r4, #0
  2a1c52:	6830      	ldr	r0, [r6, #0]
  2a1c54:	6803      	ldr	r3, [r0, #0]
  2a1c56:	689b      	ldr	r3, [r3, #8]
  2a1c58:	4798      	blx	r3
  2a1c5a:	6830      	ldr	r0, [r6, #0]
  2a1c5c:	1c21      	adds	r1, r4, #0
  2a1c5e:	2200      	movs	r2, #0
  2a1c60:	f7fb ff16 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2a1c64:	4b0d      	ldr	r3, [pc, #52]	(2a1c9c <_ZN11LevelObject6enableEv+0x90>)
  2a1c66:	1c38      	adds	r0, r7, #0
  2a1c68:	58ea      	ldr	r2, [r5, r3]
  2a1c6a:	2324      	movs	r3, #36
  2a1c6c:	5ce3      	ldrb	r3, [r4, r3]
  2a1c6e:	56d1      	ldrsb	r1, [r2, r3]
  2a1c70:	f7fb fe1a 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  2a1c74:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a1c76:	6823      	ldr	r3, [r4, #0]
  2a1c78:	1c20      	adds	r0, r4, #0
  2a1c7a:	2100      	movs	r1, #0
  2a1c7c:	681b      	ldr	r3, [r3, #0]
  2a1c7e:	2200      	movs	r2, #0
  2a1c80:	4798      	blx	r3
  2a1c82:	6920      	ldr	r0, [r4, #16]
  2a1c84:	2800      	cmp	r0, #0
  2a1c86:	d0e2      	beq.n	2a1c4e <_ZN11LevelObject6enableEv+0x42>
  2a1c88:	e7dd      	b.n	2a1c46 <_ZN11LevelObject6enableEv+0x3a>
  2a1c8a:	46c0      	nop			(mov r8, r8)
  2a1c8c:	fffff7ff 	.word	0xfffff7ff
  2a1c90:	003d1f6a 	.word	0x003d1f6a
  2a1c94:	000021ac 	.word	0x000021ac
  2a1c98:	00001e74 	.word	0x00001e74
  2a1c9c:	000005a4 	.word	0x000005a4
