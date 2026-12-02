/* _ZN5Metro10setPathPosERKN6glitch4core8vector3dIfEES5_
 * Metro::setPathPos(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50989
 * Address: 0x0032364d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50989
 * Status: analysis listing
 */

0032364c <_ZN5Metro10setPathPosERKN6glitch4core8vector3dIfEES5_>:
  32364c:	680b      	ldr	r3, [r1, #0]
  32364e:	6543      	str	r3, [r0, #84]
  323650:	684b      	ldr	r3, [r1, #4]
  323652:	6583      	str	r3, [r0, #88]
  323654:	688b      	ldr	r3, [r1, #8]
  323656:	65c3      	str	r3, [r0, #92]
  323658:	6813      	ldr	r3, [r2, #0]
  32365a:	6603      	str	r3, [r0, #96]
  32365c:	6853      	ldr	r3, [r2, #4]
  32365e:	6643      	str	r3, [r0, #100]
  323660:	6893      	ldr	r3, [r2, #8]
  323662:	6683      	str	r3, [r0, #104]
  323664:	4770      	bx	lr
