/* _ZN18SideMissionManager19setNextMissionTimerEv
 * SideMissionManager::setNextMissionTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51530
 * Address: 0x002e42d9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51530
 * Status: analysis listing
 */

002e42d8 <_ZN18SideMissionManager19setNextMissionTimerEv>:
  2e42d8:	b510      	push	{r4, lr}
  2e42da:	4c07      	ldr	r4, [pc, #28]	(2e42f8 <_ZN18SideMissionManager19setNextMissionTimerEv+0x20>)
  2e42dc:	f79a ef74 	blx	27f1c8 <_stack+0x1ff1c8>
  2e42e0:	4b06      	ldr	r3, [pc, #24]	(2e42fc <_ZN18SideMissionManager19setNextMissionTimerEv+0x24>)
  2e42e2:	21fa      	movs	r1, #250
  2e42e4:	447c      	add	r4, pc
  2e42e6:	0089      	lsls	r1, r1, #2
  2e42e8:	58e4      	ldr	r4, [r4, r3]
  2e42ea:	f79a ed22 	blx	27ed30 <_stack+0x1fed30>
  2e42ee:	23fa      	movs	r3, #250
  2e42f0:	00db      	lsls	r3, r3, #3
  2e42f2:	18c9      	adds	r1, r1, r3
  2e42f4:	6021      	str	r1, [r4, #0]
  2e42f6:	bd10      	pop	{r4, pc}
  2e42f8:	0038f8a0 	.word	0x0038f8a0
  2e42fc:	000011e0 	.word	0x000011e0
