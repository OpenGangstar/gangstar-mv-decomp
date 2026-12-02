/* _ZN11Persistence5Block4ReadEP10DataStream
 * Persistence::Block::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56267
 * Address: 0x002ca9d9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56267
 * Status: analysis listing
 */

002ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>:
  2ca9d8:	b570      	push	{r4, r5, r6, lr}
  2ca9da:	1c04      	adds	r4, r0, #0
  2ca9dc:	1c08      	adds	r0, r1, #0
  2ca9de:	1c0d      	adds	r5, r1, #0
  2ca9e0:	f09e fe40 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca9e4:	6060      	str	r0, [r4, #4]
  2ca9e6:	1c28      	adds	r0, r5, #0
  2ca9e8:	f09e fe3c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca9ec:	60a0      	str	r0, [r4, #8]
  2ca9ee:	bd70      	pop	{r4, r5, r6, pc}
