/* _ZN26MissionConditionStayWithinD2Ev
 * MissionConditionStayWithin::~MissionConditionStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62366
 * Address: 0x002e6f69  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62366
 * Status: analysis listing
 */

002e6f68 <_ZN26MissionConditionStayWithinD2Ev>:
  2e6f68:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e6f6a:	4d1e      	ldr	r5, [pc, #120]	(2e6fe4 <_ZN26MissionConditionStayWithinD2Ev+0x7c>)
  2e6f6c:	4b1e      	ldr	r3, [pc, #120]	(2e6fe8 <_ZN26MissionConditionStayWithinD2Ev+0x80>)
  2e6f6e:	1c04      	adds	r4, r0, #0
  2e6f70:	447d      	add	r5, pc
  2e6f72:	58eb      	ldr	r3, [r5, r3]
  2e6f74:	2100      	movs	r1, #0
  2e6f76:	2201      	movs	r2, #1
  2e6f78:	3308      	adds	r3, #8
  2e6f7a:	6003      	str	r3, [r0, #0]
  2e6f7c:	6840      	ldr	r0, [r0, #4]
  2e6f7e:	f7cf fcdd 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6f82:	2101      	movs	r1, #1
  2e6f84:	6860      	ldr	r0, [r4, #4]
  2e6f86:	4249      	negs	r1, r1
  2e6f88:	f7ba fea2 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6f8c:	6860      	ldr	r0, [r4, #4]
  2e6f8e:	f7b6 fc57 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e6f92:	2800      	cmp	r0, #0
  2e6f94:	d113      	bne.n	2e6fbe <_ZN26MissionConditionStayWithinD2Ev+0x56>
  2e6f96:	f06e ffa1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6f9a:	2110      	movs	r1, #16
  2e6f9c:	2200      	movs	r2, #0
  2e6f9e:	2300      	movs	r3, #0
  2e6fa0:	f06d ff32 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6fa4:	f06e ff9a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6fa8:	2111      	movs	r1, #17
  2e6faa:	2200      	movs	r2, #0
  2e6fac:	2300      	movs	r3, #0
  2e6fae:	f06d ff2b 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6fb2:	4b0e      	ldr	r3, [pc, #56]	(2e6fec <_ZN26MissionConditionStayWithinD2Ev+0x84>)
  2e6fb4:	1c20      	adds	r0, r4, #0
  2e6fb6:	58eb      	ldr	r3, [r5, r3]
  2e6fb8:	3308      	adds	r3, #8
  2e6fba:	6023      	str	r3, [r4, #0]
  2e6fbc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e6fbe:	6866      	ldr	r6, [r4, #4]
  2e6fc0:	2786      	movs	r7, #134
  2e6fc2:	007f      	lsls	r7, r7, #1
  2e6fc4:	6833      	ldr	r3, [r6, #0]
  2e6fc6:	1c30      	adds	r0, r6, #0
  2e6fc8:	59db      	ldr	r3, [r3, r7]
  2e6fca:	4798      	blx	r3
  2e6fcc:	2800      	cmp	r0, #0
  2e6fce:	d0e2      	beq.n	2e6f96 <_ZN26MissionConditionStayWithinD2Ev+0x2e>
  2e6fd0:	6833      	ldr	r3, [r6, #0]
  2e6fd2:	1c30      	adds	r0, r6, #0
  2e6fd4:	59db      	ldr	r3, [r3, r7]
  2e6fd6:	4798      	blx	r3
  2e6fd8:	2101      	movs	r1, #1
  2e6fda:	4249      	negs	r1, r1
  2e6fdc:	f7ba fe78 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6fe0:	e7d9      	b.n	2e6f96 <_ZN26MissionConditionStayWithinD2Ev+0x2e>
  2e6fe2:	46c0      	nop			(mov r8, r8)
  2e6fe4:	0038cc14 	.word	0x0038cc14
  2e6fe8:	00002014 	.word	0x00002014
  2e6fec:	00001f1c 	.word	0x00001f1c
