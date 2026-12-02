/* _ZN7ASprite8Renderer5ClearEv
 * ASprite::Renderer::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49292
 * Address: 0x0036336d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49292
 * Status: analysis listing
 */

0036336c <_ZN7ASprite8Renderer5ClearEv>:
  36336c:	b510      	push	{r4, lr}
  36336e:	2800      	cmp	r0, #0
  363370:	d002      	beq.n	363378 <_ZN7ASprite8Renderer5ClearEv+0xc>
  363372:	6803      	ldr	r3, [r0, #0]
  363374:	685b      	ldr	r3, [r3, #4]
  363376:	4798      	blx	r3
  363378:	bd10      	pop	{r4, pc}
