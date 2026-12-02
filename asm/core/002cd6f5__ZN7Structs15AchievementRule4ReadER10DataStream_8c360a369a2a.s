/* _ZN7Structs15AchievementRule4ReadER10DataStream
 * Structs::AchievementRule::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66690
 * Address: 0x002cd6f5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:meta
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66690
 * Status: analysis listing
 */

002cd6f4 <_ZN7Structs15AchievementRule4ReadER10DataStream>:
  2cd6f4:	b570      	push	{r4, r5, r6, lr}
  2cd6f6:	1c04      	adds	r4, r0, #0
  2cd6f8:	1c08      	adds	r0, r1, #0
  2cd6fa:	1c0d      	adds	r5, r1, #0
  2cd6fc:	f09b ffb2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd700:	6020      	str	r0, [r4, #0]
  2cd702:	1c28      	adds	r0, r5, #0
  2cd704:	f09b ffae 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd708:	6060      	str	r0, [r4, #4]
  2cd70a:	1c28      	adds	r0, r5, #0
  2cd70c:	f09b ffaa 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd710:	60a0      	str	r0, [r4, #8]
  2cd712:	bd70      	pop	{r4, r5, r6, pc}
