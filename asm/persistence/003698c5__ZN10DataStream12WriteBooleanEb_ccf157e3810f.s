/* _ZN10DataStream12WriteBooleanEb
 * DataStream::WriteBoolean(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54450
 * Address: 0x003698c5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54450
 * Status: analysis listing
 */

003698c4 <_ZN10DataStream12WriteBooleanEb>:
  3698c4:	b510      	push	{r4, lr}
  3698c6:	0609      	lsls	r1, r1, #24
  3698c8:	6880      	ldr	r0, [r0, #8]
  3698ca:	1609      	asrs	r1, r1, #24
  3698cc:	f000 fbda 	bl	36a084 <_ZN6Stream5WriteEc>
  3698d0:	bd10      	pop	{r4, pc}
