/* _ZN14AnimatedButton7grayOutEb
 * AnimatedButton::grayOut(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63240
 * Address: 0x002b8ee5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63240
 * Status: analysis listing
 */

002b8ee4 <_ZN14AnimatedButton7grayOutEb>:
  2b8ee4:	2900      	cmp	r1, #0
  2b8ee6:	d104      	bne.n	2b8ef2 <_ZN14AnimatedButton7grayOutEb+0xe>
  2b8ee8:	68c3      	ldr	r3, [r0, #12]
  2b8eea:	2220      	movs	r2, #32
  2b8eec:	4393      	bics	r3, r2
  2b8eee:	60c3      	str	r3, [r0, #12]
  2b8ef0:	4770      	bx	lr
  2b8ef2:	68c2      	ldr	r2, [r0, #12]
  2b8ef4:	2320      	movs	r3, #32
  2b8ef6:	4313      	orrs	r3, r2
  2b8ef8:	60c3      	str	r3, [r0, #12]
  2b8efa:	e7f9      	b.n	2b8ef0 <_ZN14AnimatedButton7grayOutEb+0xc>
