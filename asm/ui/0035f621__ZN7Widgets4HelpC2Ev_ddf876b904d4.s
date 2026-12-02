/* _ZN7Widgets4HelpC2Ev
 * Widgets::Help::Help()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59633
 * Address: 0x0035f621  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59633
 * Status: analysis listing
 */

0035f620 <_ZN7Widgets4HelpC2Ev>:
  35f620:	b570      	push	{r4, r5, r6, lr}
  35f622:	4c08      	ldr	r4, [pc, #32]	(35f644 <_ZN7Widgets4HelpC2Ev+0x24>)
  35f624:	4908      	ldr	r1, [pc, #32]	(35f648 <_ZN7Widgets4HelpC2Ev+0x28>)
  35f626:	1c05      	adds	r5, r0, #0
  35f628:	447c      	add	r4, pc
  35f62a:	1861      	adds	r1, r4, r1
  35f62c:	f7ff ff62 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f630:	4b06      	ldr	r3, [pc, #24]	(35f64c <_ZN7Widgets4HelpC2Ev+0x2c>)
  35f632:	1c28      	adds	r0, r5, #0
  35f634:	58e3      	ldr	r3, [r4, r3]
  35f636:	3308      	adds	r3, #8
  35f638:	602b      	str	r3, [r5, #0]
  35f63a:	2301      	movs	r3, #1
  35f63c:	425b      	negs	r3, r3
  35f63e:	616b      	str	r3, [r5, #20]
  35f640:	bd70      	pop	{r4, r5, r6, pc}
  35f642:	46c0      	nop			(mov r8, r8)
  35f644:	0031455c 	.word	0x0031455c
  35f648:	fff5048c 	.word	0xfff5048c
  35f64c:	00000e20 	.word	0x00000e20
