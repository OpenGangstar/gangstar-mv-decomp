/* _ZNK7ASprite24GetAnimFrameBoundingRectEii
 * ASprite::GetAnimFrameBoundingRect(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58415
 * Address: 0x00363671  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58415
 * Status: analysis listing
 */

00363670 <_ZNK7ASprite24GetAnimFrameBoundingRectEii>:
  363670:	b510      	push	{r4, lr}
  363672:	1c04      	adds	r4, r0, #0
  363674:	f7ff ffdc 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  363678:	1c01      	adds	r1, r0, #0
  36367a:	1c20      	adds	r0, r4, #0
  36367c:	f7ff fff2 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  363680:	bd10      	pop	{r4, pc}
