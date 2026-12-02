/* _ZN10DataStream9WriteByteEi
 * DataStream::WriteByte(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53694
 * Address: 0x003698b5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53694
 * Status: analysis listing
 */

003698b4 <_ZN10DataStream9WriteByteEi>:
  3698b4:	b510      	push	{r4, lr}
  3698b6:	0609      	lsls	r1, r1, #24
  3698b8:	6880      	ldr	r0, [r0, #8]
  3698ba:	1609      	asrs	r1, r1, #24
  3698bc:	f000 fbe2 	bl	36a084 <_ZN6Stream5WriteEc>
  3698c0:	bd10      	pop	{r4, pc}
