/* _ZN26MissionConditionStayWithinC2EP11LevelObjectii
 * MissionConditionStayWithin::MissionConditionStayWithin(LevelObject*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61703
 * Address: 0x002e7055  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61703
 * Status: analysis listing
 */

002e7054 <_ZN26MissionConditionStayWithinC2EP11LevelObjectii>:
  2e7054:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e7056:	4d14      	ldr	r5, [pc, #80]	(2e70a8 <_ZN26MissionConditionStayWithinC2EP11LevelObjectii+0x54>)
  2e7058:	1c1f      	adds	r7, r3, #0
  2e705a:	4b14      	ldr	r3, [pc, #80]	(2e70ac <_ZN26MissionConditionStayWithinC2EP11LevelObjectii+0x58>)
  2e705c:	447d      	add	r5, pc
  2e705e:	6041      	str	r1, [r0, #4]
  2e7060:	58eb      	ldr	r3, [r5, r3]
  2e7062:	1c04      	adds	r4, r0, #0
  2e7064:	1c16      	adds	r6, r2, #0
  2e7066:	3308      	adds	r3, #8
  2e7068:	6003      	str	r3, [r0, #0]
  2e706a:	2300      	movs	r3, #0
  2e706c:	6083      	str	r3, [r0, #8]
  2e706e:	4b10      	ldr	r3, [pc, #64]	(2e70b0 <_ZN26MissionConditionStayWithinC2EP11LevelObjectii+0x5c>)
  2e7070:	60c3      	str	r3, [r0, #12]
  2e7072:	6103      	str	r3, [r0, #16]
  2e7074:	1c08      	adds	r0, r1, #0
  2e7076:	2101      	movs	r1, #1
  2e7078:	f7ba fe2a 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e707c:	4b0d      	ldr	r3, [pc, #52]	(2e70b4 <_ZN26MissionConditionStayWithinC2EP11LevelObjectii+0x60>)
  2e707e:	6860      	ldr	r0, [r4, #4]
  2e7080:	58ea      	ldr	r2, [r5, r3]
  2e7082:	2324      	movs	r3, #36
  2e7084:	5cc3      	ldrb	r3, [r0, r3]
  2e7086:	56d3      	ldrsb	r3, [r2, r3]
  2e7088:	2b09      	cmp	r3, #9
  2e708a:	d003      	beq.n	2e7094 <_ZN26MissionConditionStayWithinC2EP11LevelObjectii+0x40>
  2e708c:	2101      	movs	r1, #1
  2e708e:	2201      	movs	r2, #1
  2e7090:	f7cf fc54 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e7094:	1c30      	adds	r0, r6, #0
  2e7096:	2164      	movs	r1, #100
  2e7098:	f797 ebb0 	blx	27e7fc <_stack+0x1fe7fc>
  2e709c:	1c03      	adds	r3, r0, #0
  2e709e:	4358      	muls	r0, r3
  2e70a0:	6167      	str	r7, [r4, #20]
  2e70a2:	60a0      	str	r0, [r4, #8]
  2e70a4:	1c20      	adds	r0, r4, #0
  2e70a6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e70a8:	0038cb28 	.word	0x0038cb28
  2e70ac:	00002014 	.word	0x00002014
  2e70b0:	00002710 	.word	0x00002710
  2e70b4:	000005a4 	.word	0x000005a4
