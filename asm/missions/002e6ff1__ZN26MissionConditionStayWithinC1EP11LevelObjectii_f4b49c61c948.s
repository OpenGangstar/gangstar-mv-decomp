/* _ZN26MissionConditionStayWithinC1EP11LevelObjectii
 * MissionConditionStayWithin::MissionConditionStayWithin(LevelObject*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66757
 * Address: 0x002e6ff1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: MissionConditionStayWithin.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66757
 * Status: analysis listing
 */

002e6ff0 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii>:
  2e6ff0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e6ff2:	4d14      	ldr	r5, [pc, #80]	(2e7044 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii+0x54>)
  2e6ff4:	1c1f      	adds	r7, r3, #0
  2e6ff6:	4b14      	ldr	r3, [pc, #80]	(2e7048 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii+0x58>)
  2e6ff8:	447d      	add	r5, pc
  2e6ffa:	6041      	str	r1, [r0, #4]
  2e6ffc:	58eb      	ldr	r3, [r5, r3]
  2e6ffe:	1c04      	adds	r4, r0, #0
  2e7000:	1c16      	adds	r6, r2, #0
  2e7002:	3308      	adds	r3, #8
  2e7004:	6003      	str	r3, [r0, #0]
  2e7006:	2300      	movs	r3, #0
  2e7008:	6083      	str	r3, [r0, #8]
  2e700a:	4b10      	ldr	r3, [pc, #64]	(2e704c <_ZN26MissionConditionStayWithinC1EP11LevelObjectii+0x5c>)
  2e700c:	60c3      	str	r3, [r0, #12]
  2e700e:	6103      	str	r3, [r0, #16]
  2e7010:	1c08      	adds	r0, r1, #0
  2e7012:	2101      	movs	r1, #1
  2e7014:	f7ba fe5c 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e7018:	4b0d      	ldr	r3, [pc, #52]	(2e7050 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii+0x60>)
  2e701a:	6860      	ldr	r0, [r4, #4]
  2e701c:	58ea      	ldr	r2, [r5, r3]
  2e701e:	2324      	movs	r3, #36
  2e7020:	5cc3      	ldrb	r3, [r0, r3]
  2e7022:	56d3      	ldrsb	r3, [r2, r3]
  2e7024:	2b09      	cmp	r3, #9
  2e7026:	d003      	beq.n	2e7030 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii+0x40>
  2e7028:	2101      	movs	r1, #1
  2e702a:	2201      	movs	r2, #1
  2e702c:	f7cf fc86 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e7030:	1c30      	adds	r0, r6, #0
  2e7032:	2164      	movs	r1, #100
  2e7034:	f797 ebe2 	blx	27e7fc <_stack+0x1fe7fc>
  2e7038:	1c03      	adds	r3, r0, #0
  2e703a:	4358      	muls	r0, r3
  2e703c:	6167      	str	r7, [r4, #20]
  2e703e:	60a0      	str	r0, [r4, #8]
  2e7040:	1c20      	adds	r0, r4, #0
  2e7042:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e7044:	0038cb8c 	.word	0x0038cb8c
  2e7048:	00002014 	.word	0x00002014
  2e704c:	00002710 	.word	0x00002710
  2e7050:	000005a4 	.word	0x000005a4
