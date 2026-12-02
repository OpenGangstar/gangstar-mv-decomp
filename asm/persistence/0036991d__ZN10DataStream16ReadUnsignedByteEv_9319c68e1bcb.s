/* _ZN10DataStream16ReadUnsignedByteEv
 * DataStream::ReadUnsignedByte()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50644
 * Address: 0x0036991d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50644
 * Status: analysis listing
 */

0036991c <_ZN10DataStream16ReadUnsignedByteEv>:
  36991c:	b510      	push	{r4, lr}
  36991e:	6880      	ldr	r0, [r0, #8]
  369920:	f000 fba2 	bl	36a068 <_ZN6Stream4ReadEv>
  369924:	0600      	lsls	r0, r0, #24
  369926:	0e00      	lsrs	r0, r0, #24
  369928:	bd10      	pop	{r4, pc}
