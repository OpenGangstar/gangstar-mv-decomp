/* _ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE
 * Transformation::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48346
 * Address: 0x0032faf5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48346
 * Status: analysis listing
 */

0032faf4 <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>:
  32faf4:	680b      	ldr	r3, [r1, #0]
  32faf6:	62c3      	str	r3, [r0, #44]
  32faf8:	684b      	ldr	r3, [r1, #4]
  32fafa:	6303      	str	r3, [r0, #48]
  32fafc:	688b      	ldr	r3, [r1, #8]
  32fafe:	6343      	str	r3, [r0, #52]
  32fb00:	4770      	bx	lr
