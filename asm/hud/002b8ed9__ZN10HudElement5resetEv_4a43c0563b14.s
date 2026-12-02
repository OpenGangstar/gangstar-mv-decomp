/* _ZN10HudElement5resetEv
 * HudElement::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69988
 * Address: 0x002b8ed9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:ui
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69988
 * Status: analysis listing
 */

002b8ed8 <_ZN10HudElement5resetEv>:
  2b8ed8:	68c3      	ldr	r3, [r0, #12]
  2b8eda:	2202      	movs	r2, #2
  2b8edc:	4393      	bics	r3, r2
  2b8ede:	60c3      	str	r3, [r0, #12]
  2b8ee0:	4770      	bx	lr
