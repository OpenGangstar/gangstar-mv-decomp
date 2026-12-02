/* _ZN7Structs7Mission4ReadER10DataStream
 * Structs::Mission::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68944
 * Address: 0x002e55cd  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:missions
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68944
 * Status: analysis listing
 */

002e55cc <_ZN7Structs7Mission4ReadER10DataStream>:
  2e55cc:	b570      	push	{r4, r5, r6, lr}
  2e55ce:	1c04      	adds	r4, r0, #0
  2e55d0:	1c08      	adds	r0, r1, #0
  2e55d2:	1c0d      	adds	r5, r1, #0
  2e55d4:	f084 f846 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e55d8:	6020      	str	r0, [r4, #0]
  2e55da:	1c28      	adds	r0, r5, #0
  2e55dc:	f084 f842 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e55e0:	6060      	str	r0, [r4, #4]
  2e55e2:	1c28      	adds	r0, r5, #0
  2e55e4:	f084 f83e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e55e8:	60a0      	str	r0, [r4, #8]
  2e55ea:	1c28      	adds	r0, r5, #0
  2e55ec:	f084 f972 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2e55f0:	60e0      	str	r0, [r4, #12]
  2e55f2:	1c28      	adds	r0, r5, #0
  2e55f4:	f084 f836 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e55f8:	6120      	str	r0, [r4, #16]
  2e55fa:	1c28      	adds	r0, r5, #0
  2e55fc:	f084 f832 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5600:	6160      	str	r0, [r4, #20]
  2e5602:	1c28      	adds	r0, r5, #0
  2e5604:	f084 f82e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5608:	61a0      	str	r0, [r4, #24]
  2e560a:	1c28      	adds	r0, r5, #0
  2e560c:	f084 f82a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5610:	61e0      	str	r0, [r4, #28]
  2e5612:	1c28      	adds	r0, r5, #0
  2e5614:	f084 f826 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5618:	6220      	str	r0, [r4, #32]
  2e561a:	1c28      	adds	r0, r5, #0
  2e561c:	f084 f822 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5620:	6260      	str	r0, [r4, #36]
  2e5622:	1c28      	adds	r0, r5, #0
  2e5624:	f084 f81e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5628:	62a0      	str	r0, [r4, #40]
  2e562a:	bd70      	pop	{r4, r5, r6, pc}
