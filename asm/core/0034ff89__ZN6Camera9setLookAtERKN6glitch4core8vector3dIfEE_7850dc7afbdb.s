/* _ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE
 * Camera::setLookAt(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66604
 * Address: 0x0034ff89  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66604
 * Status: analysis listing
 */

0034ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>:
  34ff88:	680b      	ldr	r3, [r1, #0]
  34ff8a:	6143      	str	r3, [r0, #20]
  34ff8c:	684b      	ldr	r3, [r1, #4]
  34ff8e:	6183      	str	r3, [r0, #24]
  34ff90:	688b      	ldr	r3, [r1, #8]
  34ff92:	61c3      	str	r3, [r0, #28]
  34ff94:	4770      	bx	lr
