/* _ZN5Trail17SetLastAddedPointEN6glitch4core8vector3dIfEE
 * Trail::SetLastAddedPoint(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57638
 * Address: 0x002e1cb1  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57638
 * Status: analysis listing
 */

002e1cb0 <_ZN5Trail17SetLastAddedPointEN6glitch4core8vector3dIfEE>:
  2e1cb0:	680b      	ldr	r3, [r1, #0]
  2e1cb2:	6303      	str	r3, [r0, #48]
  2e1cb4:	684b      	ldr	r3, [r1, #4]
  2e1cb6:	6343      	str	r3, [r0, #52]
  2e1cb8:	688b      	ldr	r3, [r1, #8]
  2e1cba:	6383      	str	r3, [r0, #56]
  2e1cbc:	4770      	bx	lr
