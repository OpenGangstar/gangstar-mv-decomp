/* _ZN10HudElement4hideEv
 * HudElement::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55559
 * Address: 0x002b82e1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55559
 * Status: analysis listing
 */

002b82e0 <_ZN10HudElement4hideEv>:
  2b82e0:	68c3      	ldr	r3, [r0, #12]
  2b82e2:	2203      	movs	r2, #3
  2b82e4:	4393      	bics	r3, r2
  2b82e6:	60c3      	str	r3, [r0, #12]
  2b82e8:	2200      	movs	r2, #0
  2b82ea:	2328      	movs	r3, #40
  2b82ec:	54c2      	strb	r2, [r0, r3]
  2b82ee:	4770      	bx	lr
