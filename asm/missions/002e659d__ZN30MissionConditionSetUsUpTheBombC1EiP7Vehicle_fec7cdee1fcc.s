/* _ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle
 * MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55745
 * Address: 0x002e659d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: MissionConditionSetUsUpTheBomb.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55745
 * Status: analysis listing
 */

002e659c <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle>:
  2e659c:	b570      	push	{r4, r5, r6, lr}
  2e659e:	4d06      	ldr	r5, [pc, #24]	(2e65b8 <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle+0x1c>)
  2e65a0:	1c04      	adds	r4, r0, #0
  2e65a2:	1c16      	adds	r6, r2, #0
  2e65a4:	f7ff fa5a 	bl	2e5a5c <_ZN23MissionConditionBeQuickC2Ei>
  2e65a8:	4b04      	ldr	r3, [pc, #16]	(2e65bc <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle+0x20>)
  2e65aa:	447d      	add	r5, pc
  2e65ac:	60a6      	str	r6, [r4, #8]
  2e65ae:	58eb      	ldr	r3, [r5, r3]
  2e65b0:	1c20      	adds	r0, r4, #0
  2e65b2:	3308      	adds	r3, #8
  2e65b4:	6023      	str	r3, [r4, #0]
  2e65b6:	bd70      	pop	{r4, r5, r6, pc}
  2e65b8:	0038d5da 	.word	0x0038d5da
  2e65bc:	00001b30 	.word	0x00001b30
