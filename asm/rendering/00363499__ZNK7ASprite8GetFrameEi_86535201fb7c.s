/* _ZNK7ASprite8GetFrameEi
 * ASprite::GetFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47196
 * Address: 0x00363499  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47196
 * Status: analysis listing
 */

00363498 <_ZNK7ASprite8GetFrameEi>:
  363498:	6843      	ldr	r3, [r0, #4]
  36349a:	6a98      	ldr	r0, [r3, #40]
  36349c:	181b      	adds	r3, r3, r0
  36349e:	00c8      	lsls	r0, r1, #3
  3634a0:	1a41      	subs	r1, r0, r1
  3634a2:	0089      	lsls	r1, r1, #2
  3634a4:	1858      	adds	r0, r3, r1
  3634a6:	4770      	bx	lr
