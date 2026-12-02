/* _ZN30MissionConditionSetUsUpTheBombD1Ev
 * MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57755
 * Address: 0x002e6549  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: MissionConditionSetUsUpTheBomb.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57755
 * Status: analysis listing
 */

002e6548 <_ZN30MissionConditionSetUsUpTheBombD1Ev>:
  2e6548:	b510      	push	{r4, lr}
  2e654a:	4b05      	ldr	r3, [pc, #20]	(2e6560 <_ZN30MissionConditionSetUsUpTheBombD1Ev+0x18>)
  2e654c:	4a05      	ldr	r2, [pc, #20]	(2e6564 <_ZN30MissionConditionSetUsUpTheBombD1Ev+0x1c>)
  2e654e:	1c04      	adds	r4, r0, #0
  2e6550:	447b      	add	r3, pc
  2e6552:	589a      	ldr	r2, [r3, r2]
  2e6554:	3208      	adds	r2, #8
  2e6556:	6002      	str	r2, [r0, #0]
  2e6558:	f7ff fac4 	bl	2e5ae4 <_ZN23MissionConditionBeQuickD2Ev>
  2e655c:	1c20      	adds	r0, r4, #0
  2e655e:	bd10      	pop	{r4, pc}
  2e6560:	0038d634 	.word	0x0038d634
  2e6564:	00001b30 	.word	0x00001b30
