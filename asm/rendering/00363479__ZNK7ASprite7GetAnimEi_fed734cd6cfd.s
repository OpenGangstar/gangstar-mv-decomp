/* _ZNK7ASprite7GetAnimEi
 * ASprite::GetAnim(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46120
 * Address: 0x00363479  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46120
 * Status: analysis listing
 */

00363478 <_ZNK7ASprite7GetAnimEi>:
  363478:	6843      	ldr	r3, [r0, #4]
  36347a:	6b18      	ldr	r0, [r3, #48]
  36347c:	181b      	adds	r3, r3, r0
  36347e:	0048      	lsls	r0, r1, #1
  363480:	1841      	adds	r1, r0, r1
  363482:	0089      	lsls	r1, r1, #2
  363484:	1858      	adds	r0, r3, r1
  363486:	4770      	bx	lr
