/* _ZN10HudElement19processTouchReleaseEv
 * HudElement::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60270
 * Address: 0x002b9251  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60270
 * Status: analysis listing
 */

002b9250 <_ZN10HudElement19processTouchReleaseEv>:
  2b9250:	68c3      	ldr	r3, [r0, #12]
  2b9252:	07da      	lsls	r2, r3, #31
  2b9254:	d506      	bpl.n	2b9264 <_ZN10HudElement19processTouchReleaseEv+0x14>
  2b9256:	2202      	movs	r2, #2
  2b9258:	4393      	bics	r3, r2
  2b925a:	60c3      	str	r3, [r0, #12]
  2b925c:	2300      	movs	r3, #0
  2b925e:	6403      	str	r3, [r0, #64]
  2b9260:	23ff      	movs	r3, #255
  2b9262:	6543      	str	r3, [r0, #84]
  2b9264:	4770      	bx	lr
