/* _ZN7Widgets5MoneyC1Ev
 * Widgets::Money::Money()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61211
 * Address: 0x0035f9b9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61211
 * Status: analysis listing
 */

0035f9b8 <_ZN7Widgets5MoneyC1Ev>:
  35f9b8:	b570      	push	{r4, r5, r6, lr}
  35f9ba:	4c06      	ldr	r4, [pc, #24]	(35f9d4 <_ZN7Widgets5MoneyC1Ev+0x1c>)
  35f9bc:	4906      	ldr	r1, [pc, #24]	(35f9d8 <_ZN7Widgets5MoneyC1Ev+0x20>)
  35f9be:	1c05      	adds	r5, r0, #0
  35f9c0:	447c      	add	r4, pc
  35f9c2:	1861      	adds	r1, r4, r1
  35f9c4:	f7ff fd96 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f9c8:	4b04      	ldr	r3, [pc, #16]	(35f9dc <_ZN7Widgets5MoneyC1Ev+0x24>)
  35f9ca:	1c28      	adds	r0, r5, #0
  35f9cc:	58e3      	ldr	r3, [r4, r3]
  35f9ce:	3308      	adds	r3, #8
  35f9d0:	602b      	str	r3, [r5, #0]
  35f9d2:	bd70      	pop	{r4, r5, r6, pc}
  35f9d4:	003141c4 	.word	0x003141c4
  35f9d8:	fff50528 	.word	0xfff50528
  35f9dc:	000018ac 	.word	0x000018ac
