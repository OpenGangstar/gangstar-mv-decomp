/* _ZN30MissionConditionSetUsUpTheBombD2Ev
 * MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56284
 * Address: 0x002e657d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: MissionConditionSetUsUpTheBomb.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56284
 * Status: analysis listing
 */

002e657c <_ZN30MissionConditionSetUsUpTheBombD2Ev>:
  2e657c:	b510      	push	{r4, lr}
  2e657e:	4b05      	ldr	r3, [pc, #20]	(2e6594 <_ZN30MissionConditionSetUsUpTheBombD2Ev+0x18>)
  2e6580:	4a05      	ldr	r2, [pc, #20]	(2e6598 <_ZN30MissionConditionSetUsUpTheBombD2Ev+0x1c>)
  2e6582:	1c04      	adds	r4, r0, #0
  2e6584:	447b      	add	r3, pc
  2e6586:	589a      	ldr	r2, [r3, r2]
  2e6588:	3208      	adds	r2, #8
  2e658a:	6002      	str	r2, [r0, #0]
  2e658c:	f7ff faaa 	bl	2e5ae4 <_ZN23MissionConditionBeQuickD2Ev>
  2e6590:	1c20      	adds	r0, r4, #0
  2e6592:	bd10      	pop	{r4, pc}
  2e6594:	0038d600 	.word	0x0038d600
  2e6598:	00001b30 	.word	0x00001b30
