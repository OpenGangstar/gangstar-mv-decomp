/* _ZNK7ASprite9GetAFrameEi
 * ASprite::GetAFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57372
 * Address: 0x00363489  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57372
 * Status: analysis listing
 */

00363488 <_ZNK7ASprite9GetAFrameEi>:
  363488:	6843      	ldr	r3, [r0, #4]
  36348a:	6b58      	ldr	r0, [r3, #52]
  36348c:	181b      	adds	r3, r3, r0
  36348e:	00c8      	lsls	r0, r1, #3
  363490:	1841      	adds	r1, r0, r1
  363492:	1858      	adds	r0, r3, r1
  363494:	4770      	bx	lr
