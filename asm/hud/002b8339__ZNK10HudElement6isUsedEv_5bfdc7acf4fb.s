/* _ZNK10HudElement6isUsedEv
 * HudElement::isUsed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58616
 * Address: 0x002b8339  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58616
 * Status: analysis listing
 */

002b8338 <_ZNK10HudElement6isUsedEv>:
  2b8338:	68c0      	ldr	r0, [r0, #12]
  2b833a:	0780      	lsls	r0, r0, #30
  2b833c:	0fc0      	lsrs	r0, r0, #31
  2b833e:	4770      	bx	lr
