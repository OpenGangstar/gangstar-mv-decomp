/* _ZN10HudElement4showEv
 * HudElement::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57574
 * Address: 0x002b82f1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57574
 * Status: analysis listing
 */

002b82f0 <_ZN10HudElement4showEv>:
  2b82f0:	68c2      	ldr	r2, [r0, #12]
  2b82f2:	2301      	movs	r3, #1
  2b82f4:	4313      	orrs	r3, r2
  2b82f6:	60c3      	str	r3, [r0, #12]
  2b82f8:	4770      	bx	lr
