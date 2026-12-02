/* _ZNK7ASprite10GetFModuleEi
 * ASprite::GetFModule(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59992
 * Address: 0x003634a9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59992
 * Status: analysis listing
 */

003634a8 <_ZNK7ASprite10GetFModuleEi>:
  3634a8:	6843      	ldr	r3, [r0, #4]
  3634aa:	00c9      	lsls	r1, r1, #3
  3634ac:	6ad8      	ldr	r0, [r3, #44]
  3634ae:	181b      	adds	r3, r3, r0
  3634b0:	1858      	adds	r0, r3, r1
  3634b2:	4770      	bx	lr
