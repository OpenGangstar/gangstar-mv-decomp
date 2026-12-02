/* _ZN10DataStream7ReadUTFEPci
 * DataStream::ReadUTF(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70732
 * Address: 0x003696e1  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70732
 * Status: analysis listing
 */

003696e0 <_ZN10DataStream7ReadUTFEPci>:
  3696e0:	b570      	push	{r4, r5, r6, lr}
  3696e2:	1c05      	adds	r5, r0, #0
  3696e4:	1c0c      	adds	r4, r1, #0
  3696e6:	f7ff ffb7 	bl	369658 <_ZN10DataStream9ReadShortEv>
  3696ea:	682b      	ldr	r3, [r5, #0]
  3696ec:	0406      	lsls	r6, r0, #16
  3696ee:	1436      	asrs	r6, r6, #16
  3696f0:	1c28      	adds	r0, r5, #0
  3696f2:	1c32      	adds	r2, r6, #0
  3696f4:	68db      	ldr	r3, [r3, #12]
  3696f6:	1c21      	adds	r1, r4, #0
  3696f8:	4798      	blx	r3
  3696fa:	2300      	movs	r3, #0
  3696fc:	55a3      	strb	r3, [r4, r6]
  3696fe:	1c20      	adds	r0, r4, #0
  369700:	bd70      	pop	{r4, r5, r6, pc}
