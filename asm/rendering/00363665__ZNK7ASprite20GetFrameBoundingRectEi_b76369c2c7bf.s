/* _ZNK7ASprite20GetFrameBoundingRectEi
 * ASprite::GetFrameBoundingRect(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63003
 * Address: 0x00363665  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63003
 * Status: analysis listing
 */

00363664 <_ZNK7ASprite20GetFrameBoundingRectEi>:
  363664:	b510      	push	{r4, lr}
  363666:	f7ff ff17 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  36366a:	3004      	adds	r0, #4
  36366c:	bd10      	pop	{r4, pc}
