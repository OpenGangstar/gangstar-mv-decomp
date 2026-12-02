/* _ZNK10HudElement10isBlinkingEv
 * HudElement::isBlinking() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50382
 * Address: 0x002b8305  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50382
 * Status: analysis listing
 */

002b8304 <_ZNK10HudElement10isBlinkingEv>:
  2b8304:	68c0      	ldr	r0, [r0, #12]
  2b8306:	06c0      	lsls	r0, r0, #27
  2b8308:	0fc0      	lsrs	r0, r0, #31
  2b830a:	4770      	bx	lr
