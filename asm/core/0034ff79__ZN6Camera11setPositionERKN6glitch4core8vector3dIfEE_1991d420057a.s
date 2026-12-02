/* _ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE
 * Camera::setPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60646
 * Address: 0x0034ff79  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60646
 * Status: analysis listing
 */

0034ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>:
  34ff78:	680b      	ldr	r3, [r1, #0]
  34ff7a:	6083      	str	r3, [r0, #8]
  34ff7c:	684b      	ldr	r3, [r1, #4]
  34ff7e:	60c3      	str	r3, [r0, #12]
  34ff80:	688b      	ldr	r3, [r1, #8]
  34ff82:	6103      	str	r3, [r0, #16]
  34ff84:	4770      	bx	lr
