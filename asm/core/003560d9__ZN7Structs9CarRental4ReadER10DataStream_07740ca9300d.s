/* _ZN7Structs9CarRental4ReadER10DataStream
 * Structs::CarRental::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64738
 * Address: 0x003560d9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64738
 * Status: analysis listing
 */

003560d8 <_ZN7Structs9CarRental4ReadER10DataStream>:
  3560d8:	b570      	push	{r4, r5, r6, lr}
  3560da:	1c04      	adds	r4, r0, #0
  3560dc:	1c08      	adds	r0, r1, #0
  3560de:	1c0d      	adds	r5, r1, #0
  3560e0:	f013 fbf8 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  3560e4:	6020      	str	r0, [r4, #0]
  3560e6:	1c28      	adds	r0, r5, #0
  3560e8:	f013 fabc 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3560ec:	6060      	str	r0, [r4, #4]
  3560ee:	1c28      	adds	r0, r5, #0
  3560f0:	f013 fab8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3560f4:	60a0      	str	r0, [r4, #8]
  3560f6:	1c28      	adds	r0, r5, #0
  3560f8:	f013 fab4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3560fc:	60e0      	str	r0, [r4, #12]
  3560fe:	bd70      	pop	{r4, r5, r6, pc}
