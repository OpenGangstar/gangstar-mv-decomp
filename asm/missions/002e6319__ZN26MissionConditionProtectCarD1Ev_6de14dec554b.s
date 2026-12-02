/* _ZN26MissionConditionProtectCarD1Ev
 * MissionConditionProtectCar::~MissionConditionProtectCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72501
 * Address: 0x002e6319  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: MissionConditionProtectCar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72501
 * Status: analysis listing
 */

002e6318 <_ZN26MissionConditionProtectCarD1Ev>:
  2e6318:	b570      	push	{r4, r5, r6, lr}
  2e631a:	4c09      	ldr	r4, [pc, #36]	(2e6340 <_ZN26MissionConditionProtectCarD1Ev+0x28>)
  2e631c:	4b09      	ldr	r3, [pc, #36]	(2e6344 <_ZN26MissionConditionProtectCarD1Ev+0x2c>)
  2e631e:	1c05      	adds	r5, r0, #0
  2e6320:	447c      	add	r4, pc
  2e6322:	58e3      	ldr	r3, [r4, r3]
  2e6324:	3308      	adds	r3, #8
  2e6326:	6003      	str	r3, [r0, #0]
  2e6328:	4b07      	ldr	r3, [pc, #28]	(2e6348 <_ZN26MissionConditionProtectCarD1Ev+0x30>)
  2e632a:	58e3      	ldr	r3, [r4, r3]
  2e632c:	6818      	ldr	r0, [r3, #0]
  2e632e:	f7cf fcf5 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e6332:	4b06      	ldr	r3, [pc, #24]	(2e634c <_ZN26MissionConditionProtectCarD1Ev+0x34>)
  2e6334:	1c28      	adds	r0, r5, #0
  2e6336:	58e3      	ldr	r3, [r4, r3]
  2e6338:	3308      	adds	r3, #8
  2e633a:	602b      	str	r3, [r5, #0]
  2e633c:	bd70      	pop	{r4, r5, r6, pc}
  2e633e:	46c0      	nop			(mov r8, r8)
  2e6340:	0038d864 	.word	0x0038d864
  2e6344:	00001be4 	.word	0x00001be4
  2e6348:	000034a4 	.word	0x000034a4
  2e634c:	00001f1c 	.word	0x00001f1c
