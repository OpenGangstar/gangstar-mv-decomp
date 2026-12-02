/* _ZN10DataStream5WriteEPKvi
 * DataStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68174
 * Address: 0x003695f5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68174
 * Status: analysis listing
 */

003695f4 <_ZN10DataStream5WriteEPKvi>:
  3695f4:	b510      	push	{r4, lr}
  3695f6:	6880      	ldr	r0, [r0, #8]
  3695f8:	6803      	ldr	r3, [r0, #0]
  3695fa:	691b      	ldr	r3, [r3, #16]
  3695fc:	4798      	blx	r3
  3695fe:	bd10      	pop	{r4, pc}
