/* _ZN11Persistence8BlockInt4ReadEP10DataStream
 * Persistence::BlockInt::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49261
 * Address: 0x002caa0d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49261
 * Status: analysis listing
 */

002caa0c <_ZN11Persistence8BlockInt4ReadEP10DataStream>:
  2caa0c:	b570      	push	{r4, r5, r6, lr}
  2caa0e:	1c0d      	adds	r5, r1, #0
  2caa10:	1c04      	adds	r4, r0, #0
  2caa12:	f7ff ffe1 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2caa16:	1c28      	adds	r0, r5, #0
  2caa18:	f09e fe24 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2caa1c:	60e0      	str	r0, [r4, #12]
  2caa1e:	bd70      	pop	{r4, r5, r6, pc}
