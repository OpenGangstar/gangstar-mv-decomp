/* _ZN26MissionConditionProtectCarD2Ev
 * MissionConditionProtectCar::~MissionConditionProtectCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71347
 * Address: 0x002e6365  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: MissionConditionProtectCar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71347
 * Status: analysis listing
 */

002e6364 <_ZN26MissionConditionProtectCarD2Ev>:
  2e6364:	b570      	push	{r4, r5, r6, lr}
  2e6366:	4c09      	ldr	r4, [pc, #36]	(2e638c <_ZN26MissionConditionProtectCarD2Ev+0x28>)
  2e6368:	4b09      	ldr	r3, [pc, #36]	(2e6390 <_ZN26MissionConditionProtectCarD2Ev+0x2c>)
  2e636a:	1c05      	adds	r5, r0, #0
  2e636c:	447c      	add	r4, pc
  2e636e:	58e3      	ldr	r3, [r4, r3]
  2e6370:	3308      	adds	r3, #8
  2e6372:	6003      	str	r3, [r0, #0]
  2e6374:	4b07      	ldr	r3, [pc, #28]	(2e6394 <_ZN26MissionConditionProtectCarD2Ev+0x30>)
  2e6376:	58e3      	ldr	r3, [r4, r3]
  2e6378:	6818      	ldr	r0, [r3, #0]
  2e637a:	f7cf fccf 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e637e:	4b06      	ldr	r3, [pc, #24]	(2e6398 <_ZN26MissionConditionProtectCarD2Ev+0x34>)
  2e6380:	1c28      	adds	r0, r5, #0
  2e6382:	58e3      	ldr	r3, [r4, r3]
  2e6384:	3308      	adds	r3, #8
  2e6386:	602b      	str	r3, [r5, #0]
  2e6388:	bd70      	pop	{r4, r5, r6, pc}
  2e638a:	46c0      	nop			(mov r8, r8)
  2e638c:	0038d818 	.word	0x0038d818
  2e6390:	00001be4 	.word	0x00001be4
  2e6394:	000034a4 	.word	0x000034a4
  2e6398:	00001f1c 	.word	0x00001f1c
