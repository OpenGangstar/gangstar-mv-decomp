/* _ZN11Persistence12BlockIntPair4ReadEP10DataStream
 * Persistence::BlockIntPair::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46421
 * Address: 0x002ca9f1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46421
 * Status: analysis listing
 */

002ca9f0 <_ZN11Persistence12BlockIntPair4ReadEP10DataStream>:
  2ca9f0:	b570      	push	{r4, r5, r6, lr}
  2ca9f2:	1c0d      	adds	r5, r1, #0
  2ca9f4:	1c04      	adds	r4, r0, #0
  2ca9f6:	f7ff ffef 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2ca9fa:	1c28      	adds	r0, r5, #0
  2ca9fc:	f09e fe32 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2caa00:	60e0      	str	r0, [r4, #12]
  2caa02:	1c28      	adds	r0, r5, #0
  2caa04:	f09e fe2e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2caa08:	6120      	str	r0, [r4, #16]
  2caa0a:	bd70      	pop	{r4, r5, r6, pc}
