/* _ZN5Menus8CopBribeC2Ev
 * Menus::CopBribe::CopBribe()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59996
 * Address: 0x0035d035  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59996
 * Status: analysis listing
 */

0035d034 <_ZN5Menus8CopBribeC2Ev>:
  35d034:	b570      	push	{r4, r5, r6, lr}
  35d036:	4c06      	ldr	r4, [pc, #24]	(35d050 <_ZN5Menus8CopBribeC2Ev+0x1c>)
  35d038:	4906      	ldr	r1, [pc, #24]	(35d054 <_ZN5Menus8CopBribeC2Ev+0x20>)
  35d03a:	1c05      	adds	r5, r0, #0
  35d03c:	447c      	add	r4, pc
  35d03e:	1861      	adds	r1, r4, r1
  35d040:	f7ff ffb0 	bl	35cfa4 <_ZN5Menus14ConfirmPaymentC2EPKc>
  35d044:	4b04      	ldr	r3, [pc, #16]	(35d058 <_ZN5Menus8CopBribeC2Ev+0x24>)
  35d046:	1c28      	adds	r0, r5, #0
  35d048:	58e3      	ldr	r3, [r4, r3]
  35d04a:	3308      	adds	r3, #8
  35d04c:	602b      	str	r3, [r5, #0]
  35d04e:	bd70      	pop	{r4, r5, r6, pc}
  35d050:	00316b48 	.word	0x00316b48
  35d054:	fff44be0 	.word	0xfff44be0
  35d058:	000035f0 	.word	0x000035f0
