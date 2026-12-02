/* _ZNK7ASprite9GetModuleEi
 * ASprite::GetModule(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56638
 * Address: 0x003634b5  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56638
 * Status: analysis listing
 */

003634b4 <_ZNK7ASprite9GetModuleEi>:
  3634b4:	6843      	ldr	r3, [r0, #4]
  3634b6:	6a18      	ldr	r0, [r3, #32]
  3634b8:	181b      	adds	r3, r3, r0
  3634ba:	0088      	lsls	r0, r1, #2
  3634bc:	1841      	adds	r1, r0, r1
  3634be:	0049      	lsls	r1, r1, #1
  3634c0:	1858      	adds	r0, r3, r1
  3634c2:	4770      	bx	lr
