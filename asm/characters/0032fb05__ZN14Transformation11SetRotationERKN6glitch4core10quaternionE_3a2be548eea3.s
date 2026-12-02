/* _ZN14Transformation11SetRotationERKN6glitch4core10quaternionE
 * Transformation::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70525
 * Address: 0x0032fb05  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70525
 * Status: analysis listing
 */

0032fb04 <_ZN14Transformation11SetRotationERKN6glitch4core10quaternionE>:
  32fb04:	680b      	ldr	r3, [r1, #0]
  32fb06:	6383      	str	r3, [r0, #56]
  32fb08:	684b      	ldr	r3, [r1, #4]
  32fb0a:	63c3      	str	r3, [r0, #60]
  32fb0c:	688b      	ldr	r3, [r1, #8]
  32fb0e:	6403      	str	r3, [r0, #64]
  32fb10:	68cb      	ldr	r3, [r1, #12]
  32fb12:	6443      	str	r3, [r0, #68]
  32fb14:	4770      	bx	lr
