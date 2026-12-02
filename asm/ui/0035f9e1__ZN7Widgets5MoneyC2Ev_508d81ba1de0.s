/* _ZN7Widgets5MoneyC2Ev
 * Widgets::Money::Money()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64248
 * Address: 0x0035f9e1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64248
 * Status: analysis listing
 */

0035f9e0 <_ZN7Widgets5MoneyC2Ev>:
  35f9e0:	b570      	push	{r4, r5, r6, lr}
  35f9e2:	4c06      	ldr	r4, [pc, #24]	(35f9fc <_ZN7Widgets5MoneyC2Ev+0x1c>)
  35f9e4:	4906      	ldr	r1, [pc, #24]	(35fa00 <_ZN7Widgets5MoneyC2Ev+0x20>)
  35f9e6:	1c05      	adds	r5, r0, #0
  35f9e8:	447c      	add	r4, pc
  35f9ea:	1861      	adds	r1, r4, r1
  35f9ec:	f7ff fd82 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f9f0:	4b04      	ldr	r3, [pc, #16]	(35fa04 <_ZN7Widgets5MoneyC2Ev+0x24>)
  35f9f2:	1c28      	adds	r0, r5, #0
  35f9f4:	58e3      	ldr	r3, [r4, r3]
  35f9f6:	3308      	adds	r3, #8
  35f9f8:	602b      	str	r3, [r5, #0]
  35f9fa:	bd70      	pop	{r4, r5, r6, pc}
  35f9fc:	0031419c 	.word	0x0031419c
  35fa00:	fff50528 	.word	0xfff50528
  35fa04:	000018ac 	.word	0x000018ac
