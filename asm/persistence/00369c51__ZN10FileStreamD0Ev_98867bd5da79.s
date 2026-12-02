/* _ZN10FileStreamD0Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69717
 * Address: 0x00369c51  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69717
 * Status: analysis listing
 */

00369c50 <_ZN10FileStreamD0Ev>:
  369c50:	b510      	push	{r4, lr}
  369c52:	1c04      	adds	r4, r0, #0
  369c54:	f7ff ffe2 	bl	369c1c <_ZN10FileStreamD1Ev>
  369c58:	1c20      	adds	r0, r4, #0
  369c5a:	f717 fbe3 	bl	281424 <_ZdlPv>
  369c5e:	1c20      	adds	r0, r4, #0
  369c60:	bd10      	pop	{r4, pc}
