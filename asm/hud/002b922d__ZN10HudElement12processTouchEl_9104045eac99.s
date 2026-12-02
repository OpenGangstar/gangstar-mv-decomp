/* _ZN10HudElement12processTouchEl
 * HudElement::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47809
 * Address: 0x002b922d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47809
 * Status: analysis listing
 */

002b922c <_ZN10HudElement12processTouchEl>:
  2b922c:	68c3      	ldr	r3, [r0, #12]
  2b922e:	07da      	lsls	r2, r3, #31
  2b9230:	d502      	bpl.n	2b9238 <_ZN10HudElement12processTouchEl+0xc>
  2b9232:	2202      	movs	r2, #2
  2b9234:	4313      	orrs	r3, r2
  2b9236:	60c3      	str	r3, [r0, #12]
  2b9238:	4770      	bx	lr
