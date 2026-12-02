/* _ZNK11Persistence12BlockIntPair5WriteEP10DataStream
 * Persistence::BlockIntPair::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65999
 * Address: 0x002ca9a9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65999
 * Status: analysis listing
 */

002ca9a8 <_ZNK11Persistence12BlockIntPair5WriteEP10DataStream>:
  2ca9a8:	b570      	push	{r4, r5, r6, lr}
  2ca9aa:	1c05      	adds	r5, r0, #0
  2ca9ac:	1c0c      	adds	r4, r1, #0
  2ca9ae:	f7ff ffd5 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2ca9b2:	68e9      	ldr	r1, [r5, #12]
  2ca9b4:	1c20      	adds	r0, r4, #0
  2ca9b6:	f09e fecd 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca9ba:	6929      	ldr	r1, [r5, #16]
  2ca9bc:	1c20      	adds	r0, r4, #0
  2ca9be:	f09e fec9 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca9c2:	bd70      	pop	{r4, r5, r6, pc}
