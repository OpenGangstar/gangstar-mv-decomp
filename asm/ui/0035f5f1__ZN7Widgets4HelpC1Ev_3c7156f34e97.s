/* _ZN7Widgets4HelpC1Ev
 * Widgets::Help::Help()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59703
 * Address: 0x0035f5f1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59703
 * Status: analysis listing
 */

0035f5f0 <_ZN7Widgets4HelpC1Ev>:
  35f5f0:	b570      	push	{r4, r5, r6, lr}
  35f5f2:	4c08      	ldr	r4, [pc, #32]	(35f614 <_ZN7Widgets4HelpC1Ev+0x24>)
  35f5f4:	4908      	ldr	r1, [pc, #32]	(35f618 <_ZN7Widgets4HelpC1Ev+0x28>)
  35f5f6:	1c05      	adds	r5, r0, #0
  35f5f8:	447c      	add	r4, pc
  35f5fa:	1861      	adds	r1, r4, r1
  35f5fc:	f7ff ff7a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f600:	4b06      	ldr	r3, [pc, #24]	(35f61c <_ZN7Widgets4HelpC1Ev+0x2c>)
  35f602:	1c28      	adds	r0, r5, #0
  35f604:	58e3      	ldr	r3, [r4, r3]
  35f606:	3308      	adds	r3, #8
  35f608:	602b      	str	r3, [r5, #0]
  35f60a:	2301      	movs	r3, #1
  35f60c:	425b      	negs	r3, r3
  35f60e:	616b      	str	r3, [r5, #20]
  35f610:	bd70      	pop	{r4, r5, r6, pc}
  35f612:	46c0      	nop			(mov r8, r8)
  35f614:	0031458c 	.word	0x0031458c
  35f618:	fff5048c 	.word	0xfff5048c
  35f61c:	00000e20 	.word	0x00000e20
