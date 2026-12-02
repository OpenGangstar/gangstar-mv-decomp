/* _ZN7ASprite7_setPtrEPh
 * ASprite::_setPtr(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66041
 * Address: 0x00363a59  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66041
 * Status: analysis listing
 */

00363a58 <_ZN7ASprite7_setPtrEPh>:
  363a58:	b510      	push	{r4, lr}
  363a5a:	6041      	str	r1, [r0, #4]
  363a5c:	2900      	cmp	r1, #0
  363a5e:	d002      	beq.n	363a66 <_ZN7ASprite7_setPtrEPh+0xe>
  363a60:	1c08      	adds	r0, r1, #0
  363a62:	f001 ffa1 	bl	3659a8 <_ZN11ASpriteData4SwapEv>
  363a66:	bd10      	pop	{r4, pc}
