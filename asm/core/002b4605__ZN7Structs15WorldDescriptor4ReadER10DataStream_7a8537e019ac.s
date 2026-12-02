/* _ZN7Structs15WorldDescriptor4ReadER10DataStream
 * Structs::WorldDescriptor::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59507
 * Address: 0x002b4605  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59507
 * Status: analysis listing
 */

002b4604 <_ZN7Structs15WorldDescriptor4ReadER10DataStream>:
  2b4604:	b570      	push	{r4, r5, r6, lr}
  2b4606:	1c04      	adds	r4, r0, #0
  2b4608:	1c08      	adds	r0, r1, #0
  2b460a:	1c0d      	adds	r5, r1, #0
  2b460c:	f0b5 f82a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2b4610:	6020      	str	r0, [r4, #0]
  2b4612:	1c28      	adds	r0, r5, #0
  2b4614:	f0b5 f95e 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2b4618:	6060      	str	r0, [r4, #4]
  2b461a:	1c28      	adds	r0, r5, #0
  2b461c:	f0b5 f95a 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2b4620:	60a0      	str	r0, [r4, #8]
  2b4622:	1c28      	adds	r0, r5, #0
  2b4624:	f0b5 f956 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2b4628:	60e0      	str	r0, [r4, #12]
  2b462a:	1c28      	adds	r0, r5, #0
  2b462c:	f0b5 f81a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2b4630:	6120      	str	r0, [r4, #16]
  2b4632:	1c28      	adds	r0, r5, #0
  2b4634:	f0b5 f94e 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2b4638:	6160      	str	r0, [r4, #20]
  2b463a:	bd70      	pop	{r4, r5, r6, pc}
