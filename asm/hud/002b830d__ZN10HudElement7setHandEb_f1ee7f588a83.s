/* _ZN10HudElement7setHandEb
 * HudElement::setHand(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60599
 * Address: 0x002b830d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60599
 * Status: analysis listing
 */

002b830c <_ZN10HudElement7setHandEb>:
  2b830c:	2900      	cmp	r1, #0
  2b830e:	d104      	bne.n	2b831a <_ZN10HudElement7setHandEb+0xe>
  2b8310:	68c3      	ldr	r3, [r0, #12]
  2b8312:	2208      	movs	r2, #8
  2b8314:	4393      	bics	r3, r2
  2b8316:	60c3      	str	r3, [r0, #12]
  2b8318:	4770      	bx	lr
  2b831a:	68c2      	ldr	r2, [r0, #12]
  2b831c:	2308      	movs	r3, #8
  2b831e:	4313      	orrs	r3, r2
  2b8320:	60c3      	str	r3, [r0, #12]
  2b8322:	e7f9      	b.n	2b8318 <_ZN10HudElement7setHandEb+0xc>
