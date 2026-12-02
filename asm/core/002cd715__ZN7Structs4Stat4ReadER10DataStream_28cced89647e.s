/* _ZN7Structs4Stat4ReadER10DataStream
 * Structs::Stat::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56090
 * Address: 0x002cd715  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:meta
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56090
 * Status: analysis listing
 */

002cd714 <_ZN7Structs4Stat4ReadER10DataStream>:
  2cd714:	b570      	push	{r4, r5, r6, lr}
  2cd716:	1c04      	adds	r4, r0, #0
  2cd718:	1c08      	adds	r0, r1, #0
  2cd71a:	1c0d      	adds	r5, r1, #0
  2cd71c:	f09b ffa2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd720:	6020      	str	r0, [r4, #0]
  2cd722:	1c28      	adds	r0, r5, #0
  2cd724:	f09b ff9e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd728:	6060      	str	r0, [r4, #4]
  2cd72a:	1c28      	adds	r0, r5, #0
  2cd72c:	f09b ff9a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd730:	60a0      	str	r0, [r4, #8]
  2cd732:	bd70      	pop	{r4, r5, r6, pc}
