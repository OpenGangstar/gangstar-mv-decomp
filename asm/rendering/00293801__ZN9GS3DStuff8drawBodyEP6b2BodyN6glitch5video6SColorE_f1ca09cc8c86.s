/* _ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE
 * GS3DStuff::drawBody(b2Body*, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66136
 * Address: 0x00293801  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66136
 * Status: analysis listing
 */

00293800 <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE>:
  293800:	b530      	push	{r4, r5, lr}
  293802:	b083      	sub	sp, #12
  293804:	9101      	str	r1, [sp, #4]
  293806:	6e44      	ldr	r4, [r0, #100]
  293808:	2c00      	cmp	r4, #0
  29380a:	d007      	beq.n	29381c <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE+0x1c>
  29380c:	ad01      	add	r5, sp, #4
  29380e:	1c20      	adds	r0, r4, #0
  293810:	6829      	ldr	r1, [r5, #0]
  293812:	f7ff fdd9 	bl	2933c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE>
  293816:	68a4      	ldr	r4, [r4, #8]
  293818:	2c00      	cmp	r4, #0
  29381a:	d1f8      	bne.n	29380e <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE+0xe>
  29381c:	b003      	add	sp, #12
  29381e:	bd30      	pop	{r4, r5, pc}
