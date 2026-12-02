/* _ZN7ASprite9_erasePtrEv
 * ASprite::_erasePtr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51346
 * Address: 0x00363ae9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51346
 * Status: analysis listing
 */

00363ae8 <_ZN7ASprite9_erasePtrEv>:
  363ae8:	b510      	push	{r4, lr}
  363aea:	7a03      	ldrb	r3, [r0, #8]
  363aec:	1c04      	adds	r4, r0, #0
  363aee:	2b00      	cmp	r3, #0
  363af0:	d007      	beq.n	363b02 <_ZN7ASprite9_erasePtrEv+0x1a>
  363af2:	6840      	ldr	r0, [r0, #4]
  363af4:	2800      	cmp	r0, #0
  363af6:	d001      	beq.n	363afc <_ZN7ASprite9_erasePtrEv+0x14>
  363af8:	f71d fc8e 	bl	281418 <_ZdaPv>
  363afc:	2300      	movs	r3, #0
  363afe:	6063      	str	r3, [r4, #4]
  363b00:	7223      	strb	r3, [r4, #8]
  363b02:	2300      	movs	r3, #0
  363b04:	6063      	str	r3, [r4, #4]
  363b06:	bd10      	pop	{r4, pc}
