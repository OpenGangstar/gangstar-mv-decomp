/* _ZNK11Persistence11BlockString5WriteEP10DataStream
 * Persistence::BlockString::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65307
 * Address: 0x002ca985  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65307
 * Status: analysis listing
 */

002ca984 <_ZNK11Persistence11BlockString5WriteEP10DataStream>:
  2ca984:	b570      	push	{r4, r5, r6, lr}
  2ca986:	1c04      	adds	r4, r0, #0
  2ca988:	1c0d      	adds	r5, r1, #0
  2ca98a:	f7ff ffe7 	bl	2ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>
  2ca98e:	68e1      	ldr	r1, [r4, #12]
  2ca990:	1c28      	adds	r0, r5, #0
  2ca992:	f09e fedf 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca996:	68e2      	ldr	r2, [r4, #12]
  2ca998:	2a00      	cmp	r2, #0
  2ca99a:	dd04      	ble.n	2ca9a6 <_ZNK11Persistence11BlockString5WriteEP10DataStream+0x22>
  2ca99c:	682b      	ldr	r3, [r5, #0]
  2ca99e:	6921      	ldr	r1, [r4, #16]
  2ca9a0:	1c28      	adds	r0, r5, #0
  2ca9a2:	691b      	ldr	r3, [r3, #16]
  2ca9a4:	4798      	blx	r3
  2ca9a6:	bd70      	pop	{r4, r5, r6, pc}
