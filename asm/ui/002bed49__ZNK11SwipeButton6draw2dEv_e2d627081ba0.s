/* _ZNK11SwipeButton6draw2dEv
 * SwipeButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56308
 * Address: 0x002bed49  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56308
 * Status: analysis listing
 */

002bed48 <_ZNK11SwipeButton6draw2dEv>:
  2bed48:	b500      	push	{lr}
  2bed4a:	68c3      	ldr	r3, [r0, #12]
  2bed4c:	b083      	sub	sp, #12
  2bed4e:	07da      	lsls	r2, r3, #31
  2bed50:	d507      	bpl.n	2bed62 <_ZNK11SwipeButton6draw2dEv+0x1a>
  2bed52:	6ac3      	ldr	r3, [r0, #44]
  2bed54:	6b01      	ldr	r1, [r0, #48]
  2bed56:	2200      	movs	r2, #0
  2bed58:	1c18      	adds	r0, r3, #0
  2bed5a:	2300      	movs	r3, #0
  2bed5c:	9200      	str	r2, [sp, #0]
  2bed5e:	f0a5 fd31 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bed62:	b003      	add	sp, #12
  2bed64:	bd00      	pop	{pc}
