/* _ZN4ItemD0Ev
 * Item::~Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48218
 * Address: 0x00322a7d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48218
 * Status: analysis listing
 */

00322a7c <_ZN4ItemD0Ev>:
  322a7c:	b510      	push	{r4, lr}
  322a7e:	1c04      	adds	r4, r0, #0
  322a80:	f7ff ffe8 	bl	322a54 <_ZN4ItemD1Ev>
  322a84:	1c20      	adds	r0, r4, #0
  322a86:	f75e fccd 	bl	281424 <_ZdlPv>
  322a8a:	1c20      	adds	r0, r4, #0
  322a8c:	bd10      	pop	{r4, pc}
