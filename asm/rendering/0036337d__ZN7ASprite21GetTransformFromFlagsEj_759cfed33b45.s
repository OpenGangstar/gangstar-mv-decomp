/* _ZN7ASprite21GetTransformFromFlagsEj
 * ASprite::GetTransformFromFlags(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51257
 * Address: 0x0036337d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51257
 * Status: analysis listing
 */

0036337c <_ZN7ASprite21GetTransformFromFlagsEj>:
  36337c:	06c3      	lsls	r3, r0, #27
  36337e:	d503      	bpl.n	363388 <_ZN7ASprite21GetTransformFromFlagsEj+0xc>
  363380:	0680      	lsls	r0, r0, #26
  363382:	0fc0      	lsrs	r0, r0, #31
  363384:	3001      	adds	r0, #1
  363386:	4770      	bx	lr
  363388:	0683      	lsls	r3, r0, #26
  36338a:	17db      	asrs	r3, r3, #31
  36338c:	2003      	movs	r0, #3
  36338e:	4018      	ands	r0, r3
  363390:	e7f9      	b.n	363386 <_ZN7ASprite21GetTransformFromFlagsEj+0xa>
