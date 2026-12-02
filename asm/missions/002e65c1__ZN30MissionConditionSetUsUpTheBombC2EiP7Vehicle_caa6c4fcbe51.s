/* _ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle
 * MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52504
 * Address: 0x002e65c1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: MissionConditionSetUsUpTheBomb.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52504
 * Status: analysis listing
 */

002e65c0 <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle>:
  2e65c0:	b570      	push	{r4, r5, r6, lr}
  2e65c2:	4d06      	ldr	r5, [pc, #24]	(2e65dc <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle+0x1c>)
  2e65c4:	1c04      	adds	r4, r0, #0
  2e65c6:	1c16      	adds	r6, r2, #0
  2e65c8:	f7ff fa48 	bl	2e5a5c <_ZN23MissionConditionBeQuickC2Ei>
  2e65cc:	4b04      	ldr	r3, [pc, #16]	(2e65e0 <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle+0x20>)
  2e65ce:	447d      	add	r5, pc
  2e65d0:	60a6      	str	r6, [r4, #8]
  2e65d2:	58eb      	ldr	r3, [r5, r3]
  2e65d4:	1c20      	adds	r0, r4, #0
  2e65d6:	3308      	adds	r3, #8
  2e65d8:	6023      	str	r3, [r4, #0]
  2e65da:	bd70      	pop	{r4, r5, r6, pc}
  2e65dc:	0038d5b6 	.word	0x0038d5b6
  2e65e0:	00001b30 	.word	0x00001b30
