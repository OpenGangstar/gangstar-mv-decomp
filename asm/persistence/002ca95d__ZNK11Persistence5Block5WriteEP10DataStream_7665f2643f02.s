/* _ZNK11Persistence5Block5WriteEP10DataStream
 * Persistence::Block::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51062
 * Address: 0x002ca95d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51062
 * Status: analysis listing
 */

002ca95c <_ZNK11Persistence5Block5WriteEP10DataStream>:
  2ca95c:	b570      	push	{r4, r5, r6, lr}
  2ca95e:	1c0d      	adds	r5, r1, #0
  2ca960:	1c04      	adds	r4, r0, #0
  2ca962:	6841      	ldr	r1, [r0, #4]
  2ca964:	1c28      	adds	r0, r5, #0
  2ca966:	f09e fef5 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca96a:	6823      	ldr	r3, [r4, #0]
  2ca96c:	1c20      	adds	r0, r4, #0
  2ca96e:	691b      	ldr	r3, [r3, #16]
  2ca970:	4798      	blx	r3
  2ca972:	1c06      	adds	r6, r0, #0
  2ca974:	1c20      	adds	r0, r4, #0
  2ca976:	f7ff fe73 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2ca97a:	1a31      	subs	r1, r6, r0
  2ca97c:	1c28      	adds	r0, r5, #0
  2ca97e:	f09e fee9 	bl	369754 <_ZN10DataStream8WriteIntEi>
  2ca982:	bd70      	pop	{r4, r5, r6, pc}
