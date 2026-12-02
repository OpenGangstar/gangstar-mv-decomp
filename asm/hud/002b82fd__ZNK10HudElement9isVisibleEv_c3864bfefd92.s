/* _ZNK10HudElement9isVisibleEv
 * HudElement::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70527
 * Address: 0x002b82fd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70527
 * Status: analysis listing
 */

002b82fc <_ZNK10HudElement9isVisibleEv>:
  2b82fc:	68c0      	ldr	r0, [r0, #12]
  2b82fe:	2301      	movs	r3, #1
  2b8300:	4018      	ands	r0, r3
  2b8302:	4770      	bx	lr
