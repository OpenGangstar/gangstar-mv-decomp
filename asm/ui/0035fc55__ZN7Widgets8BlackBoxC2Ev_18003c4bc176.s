/* _ZN7Widgets8BlackBoxC2Ev
 * Widgets::BlackBox::BlackBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53690
 * Address: 0x0035fc55  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53690
 * Status: analysis listing
 */

0035fc54 <_ZN7Widgets8BlackBoxC2Ev>:
  35fc54:	b570      	push	{r4, r5, r6, lr}
  35fc56:	4c07      	ldr	r4, [pc, #28]	(35fc74 <_ZN7Widgets8BlackBoxC2Ev+0x20>)
  35fc58:	4907      	ldr	r1, [pc, #28]	(35fc78 <_ZN7Widgets8BlackBoxC2Ev+0x24>)
  35fc5a:	1c05      	adds	r5, r0, #0
  35fc5c:	447c      	add	r4, pc
  35fc5e:	1861      	adds	r1, r4, r1
  35fc60:	f7ff fc48 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fc64:	4b05      	ldr	r3, [pc, #20]	(35fc7c <_ZN7Widgets8BlackBoxC2Ev+0x28>)
  35fc66:	1c28      	adds	r0, r5, #0
  35fc68:	58e3      	ldr	r3, [r4, r3]
  35fc6a:	3308      	adds	r3, #8
  35fc6c:	602b      	str	r3, [r5, #0]
  35fc6e:	2300      	movs	r3, #0
  35fc70:	616b      	str	r3, [r5, #20]
  35fc72:	bd70      	pop	{r4, r5, r6, pc}
  35fc74:	00313f28 	.word	0x00313f28
  35fc78:	fff50574 	.word	0xfff50574
  35fc7c:	000031d4 	.word	0x000031d4
