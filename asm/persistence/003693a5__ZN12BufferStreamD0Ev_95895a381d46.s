/* _ZN12BufferStreamD0Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63617
 * Address: 0x003693a5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63617
 * Status: analysis listing
 */

003693a4 <_ZN12BufferStreamD0Ev>:
  3693a4:	b510      	push	{r4, lr}
  3693a6:	1c04      	adds	r4, r0, #0
  3693a8:	f7ff feb2 	bl	369110 <_ZN12BufferStreamD1Ev>
  3693ac:	1c20      	adds	r0, r4, #0
  3693ae:	f718 f839 	bl	281424 <_ZdlPv>
  3693b2:	1c20      	adds	r0, r4, #0
  3693b4:	bd10      	pop	{r4, pc}
