/* _ZN26MissionConditionStayWithinD1Ev
 * MissionConditionStayWithin::~MissionConditionStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55305
 * Address: 0x002e6ecd  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55305
 * Status: analysis listing
 */

002e6ecc <_ZN26MissionConditionStayWithinD1Ev>:
  2e6ecc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e6ece:	4d1e      	ldr	r5, [pc, #120]	(2e6f48 <_ZN26MissionConditionStayWithinD1Ev+0x7c>)
  2e6ed0:	4b1e      	ldr	r3, [pc, #120]	(2e6f4c <_ZN26MissionConditionStayWithinD1Ev+0x80>)
  2e6ed2:	1c04      	adds	r4, r0, #0
  2e6ed4:	447d      	add	r5, pc
  2e6ed6:	58eb      	ldr	r3, [r5, r3]
  2e6ed8:	2100      	movs	r1, #0
  2e6eda:	2201      	movs	r2, #1
  2e6edc:	3308      	adds	r3, #8
  2e6ede:	6003      	str	r3, [r0, #0]
  2e6ee0:	6840      	ldr	r0, [r0, #4]
  2e6ee2:	f7cf fd2b 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6ee6:	2101      	movs	r1, #1
  2e6ee8:	6860      	ldr	r0, [r4, #4]
  2e6eea:	4249      	negs	r1, r1
  2e6eec:	f7ba fef0 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6ef0:	6860      	ldr	r0, [r4, #4]
  2e6ef2:	f7b6 fca5 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e6ef6:	2800      	cmp	r0, #0
  2e6ef8:	d113      	bne.n	2e6f22 <_ZN26MissionConditionStayWithinD1Ev+0x56>
  2e6efa:	f06e ffef 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6efe:	2110      	movs	r1, #16
  2e6f00:	2200      	movs	r2, #0
  2e6f02:	2300      	movs	r3, #0
  2e6f04:	f06d ff80 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6f08:	f06e ffe8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6f0c:	2111      	movs	r1, #17
  2e6f0e:	2200      	movs	r2, #0
  2e6f10:	2300      	movs	r3, #0
  2e6f12:	f06d ff79 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e6f16:	4b0e      	ldr	r3, [pc, #56]	(2e6f50 <_ZN26MissionConditionStayWithinD1Ev+0x84>)
  2e6f18:	1c20      	adds	r0, r4, #0
  2e6f1a:	58eb      	ldr	r3, [r5, r3]
  2e6f1c:	3308      	adds	r3, #8
  2e6f1e:	6023      	str	r3, [r4, #0]
  2e6f20:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e6f22:	6866      	ldr	r6, [r4, #4]
  2e6f24:	2786      	movs	r7, #134
  2e6f26:	007f      	lsls	r7, r7, #1
  2e6f28:	6833      	ldr	r3, [r6, #0]
  2e6f2a:	1c30      	adds	r0, r6, #0
  2e6f2c:	59db      	ldr	r3, [r3, r7]
  2e6f2e:	4798      	blx	r3
  2e6f30:	2800      	cmp	r0, #0
  2e6f32:	d0e2      	beq.n	2e6efa <_ZN26MissionConditionStayWithinD1Ev+0x2e>
  2e6f34:	6833      	ldr	r3, [r6, #0]
  2e6f36:	1c30      	adds	r0, r6, #0
  2e6f38:	59db      	ldr	r3, [r3, r7]
  2e6f3a:	4798      	blx	r3
  2e6f3c:	2101      	movs	r1, #1
  2e6f3e:	4249      	negs	r1, r1
  2e6f40:	f7ba fec6 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6f44:	e7d9      	b.n	2e6efa <_ZN26MissionConditionStayWithinD1Ev+0x2e>
  2e6f46:	46c0      	nop			(mov r8, r8)
  2e6f48:	0038ccb0 	.word	0x0038ccb0
  2e6f4c:	00002014 	.word	0x00002014
  2e6f50:	00001f1c 	.word	0x00001f1c
