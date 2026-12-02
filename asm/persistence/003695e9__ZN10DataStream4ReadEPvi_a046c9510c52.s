/* _ZN10DataStream4ReadEPvi
 * DataStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68590
 * Address: 0x003695e9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68590
 * Status: analysis listing
 */

003695e8 <_ZN10DataStream4ReadEPvi>:
  3695e8:	b510      	push	{r4, lr}
  3695ea:	6880      	ldr	r0, [r0, #8]
  3695ec:	6803      	ldr	r3, [r0, #0]
  3695ee:	68db      	ldr	r3, [r3, #12]
  3695f0:	4798      	blx	r3
  3695f2:	bd10      	pop	{r4, pc}
