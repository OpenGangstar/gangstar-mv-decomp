/* _ZN10HudElement7setUsedEb
 * HudElement::setUsed(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46025
 * Address: 0x002b8341  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46025
 * Status: analysis listing
 */

002b8340 <_ZN10HudElement7setUsedEb>:
  2b8340:	2900      	cmp	r1, #0
  2b8342:	d104      	bne.n	2b834e <_ZN10HudElement7setUsedEb+0xe>
  2b8344:	68c3      	ldr	r3, [r0, #12]
  2b8346:	2202      	movs	r2, #2
  2b8348:	4393      	bics	r3, r2
  2b834a:	60c3      	str	r3, [r0, #12]
  2b834c:	4770      	bx	lr
  2b834e:	68c2      	ldr	r2, [r0, #12]
  2b8350:	2302      	movs	r3, #2
  2b8352:	4313      	orrs	r3, r2
  2b8354:	60c3      	str	r3, [r0, #12]
  2b8356:	e7f9      	b.n	2b834c <_ZN10HudElement7setUsedEb+0xc>
