/* _ZNK10DataStream4TellEv
 * DataStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46257
 * Address: 0x0036960d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46257
 * Status: analysis listing
 */

0036960c <_ZNK10DataStream4TellEv>:
  36960c:	b510      	push	{r4, lr}
  36960e:	6880      	ldr	r0, [r0, #8]
  369610:	6803      	ldr	r3, [r0, #0]
  369612:	699b      	ldr	r3, [r3, #24]
  369614:	4798      	blx	r3
  369616:	bd10      	pop	{r4, pc}
