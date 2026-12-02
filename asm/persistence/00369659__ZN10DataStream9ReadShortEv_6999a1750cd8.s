/* _ZN10DataStream9ReadShortEv
 * DataStream::ReadShort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62290
 * Address: 0x00369659  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62290
 * Status: analysis listing
 */

00369658 <_ZN10DataStream9ReadShortEv>:
  369658:	b510      	push	{r4, lr}
  36965a:	f7ff ffe3 	bl	369624 <_ZN10DataStream17ReadUnsignedShortEv>
  36965e:	0400      	lsls	r0, r0, #16
  369660:	1400      	asrs	r0, r0, #16
  369662:	bd10      	pop	{r4, pc}
