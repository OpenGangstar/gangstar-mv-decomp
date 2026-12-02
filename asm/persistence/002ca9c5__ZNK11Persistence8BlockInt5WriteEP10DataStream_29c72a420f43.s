/* _ZNK11Persistence8BlockInt5WriteEP10DataStream
 * Persistence::BlockInt::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69024
 * Address: 0x002ca9c5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69024
 * Status: analysis listing
 */

002ca9c4 <_ZNK11Persistence8BlockInt5WriteEP10DataStream>:
  2ca9c4:	b570      	push	{r4, r5, r6, lr}
  2ca9c6:	1c05      	adds	r5, r0, #0
  2ca9c8:	1c0c      	adds	r4, r1, #0
  2ca9ca:	f7ff ffc7 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2ca9ce:	68e9      	ldr	r1, [r5, #12]
  2ca9d0:	1c20      	adds	r0, r4, #0
  2ca9d2:	f09e febf 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca9d6:	bd70      	pop	{r4, r5, r6, pc}
