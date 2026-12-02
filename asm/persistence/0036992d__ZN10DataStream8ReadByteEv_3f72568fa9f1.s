/* _ZN10DataStream8ReadByteEv
 * DataStream::ReadByte()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51511
 * Address: 0x0036992d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51511
 * Status: analysis listing
 */

0036992c <_ZN10DataStream8ReadByteEv>:
  36992c:	b510      	push	{r4, lr}
  36992e:	6880      	ldr	r0, [r0, #8]
  369930:	f000 fb9a 	bl	36a068 <_ZN6Stream4ReadEv>
  369934:	0600      	lsls	r0, r0, #24
  369936:	1600      	asrs	r0, r0, #24
  369938:	bd10      	pop	{r4, pc}
