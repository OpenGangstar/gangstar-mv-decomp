/* _ZN7Widgets8BlackBoxC1Ev
 * Widgets::BlackBox::BlackBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58876
 * Address: 0x0035fc29  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58876
 * Status: analysis listing
 */

0035fc28 <_ZN7Widgets8BlackBoxC1Ev>:
  35fc28:	b570      	push	{r4, r5, r6, lr}
  35fc2a:	4c07      	ldr	r4, [pc, #28]	(35fc48 <_ZN7Widgets8BlackBoxC1Ev+0x20>)
  35fc2c:	4907      	ldr	r1, [pc, #28]	(35fc4c <_ZN7Widgets8BlackBoxC1Ev+0x24>)
  35fc2e:	1c05      	adds	r5, r0, #0
  35fc30:	447c      	add	r4, pc
  35fc32:	1861      	adds	r1, r4, r1
  35fc34:	f7ff fc5e 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fc38:	4b05      	ldr	r3, [pc, #20]	(35fc50 <_ZN7Widgets8BlackBoxC1Ev+0x28>)
  35fc3a:	1c28      	adds	r0, r5, #0
  35fc3c:	58e3      	ldr	r3, [r4, r3]
  35fc3e:	3308      	adds	r3, #8
  35fc40:	602b      	str	r3, [r5, #0]
  35fc42:	2300      	movs	r3, #0
  35fc44:	616b      	str	r3, [r5, #20]
  35fc46:	bd70      	pop	{r4, r5, r6, pc}
  35fc48:	00313f54 	.word	0x00313f54
  35fc4c:	fff50574 	.word	0xfff50574
  35fc50:	000031d4 	.word	0x000031d4
