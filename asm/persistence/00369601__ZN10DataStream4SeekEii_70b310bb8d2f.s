/* _ZN10DataStream4SeekEii
 * DataStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61262
 * Address: 0x00369601  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61262
 * Status: analysis listing
 */

00369600 <_ZN10DataStream4SeekEii>:
  369600:	b510      	push	{r4, lr}
  369602:	6880      	ldr	r0, [r0, #8]
  369604:	6803      	ldr	r3, [r0, #0]
  369606:	695b      	ldr	r3, [r3, #20]
  369608:	4798      	blx	r3
  36960a:	bd10      	pop	{r4, pc}
