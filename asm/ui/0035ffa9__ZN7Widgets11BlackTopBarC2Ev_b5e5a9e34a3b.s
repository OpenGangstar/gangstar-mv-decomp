/* _ZN7Widgets11BlackTopBarC2Ev
 * Widgets::BlackTopBar::BlackTopBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63723
 * Address: 0x0035ffa9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63723
 * Status: analysis listing
 */

0035ffa8 <_ZN7Widgets11BlackTopBarC2Ev>:
  35ffa8:	b570      	push	{r4, r5, r6, lr}
  35ffaa:	4c06      	ldr	r4, [pc, #24]	(35ffc4 <_ZN7Widgets11BlackTopBarC2Ev+0x1c>)
  35ffac:	4906      	ldr	r1, [pc, #24]	(35ffc8 <_ZN7Widgets11BlackTopBarC2Ev+0x20>)
  35ffae:	1c05      	adds	r5, r0, #0
  35ffb0:	447c      	add	r4, pc
  35ffb2:	1861      	adds	r1, r4, r1
  35ffb4:	f7ff fa9e 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ffb8:	4b04      	ldr	r3, [pc, #16]	(35ffcc <_ZN7Widgets11BlackTopBarC2Ev+0x24>)
  35ffba:	1c28      	adds	r0, r5, #0
  35ffbc:	58e3      	ldr	r3, [r4, r3]
  35ffbe:	3308      	adds	r3, #8
  35ffc0:	602b      	str	r3, [r5, #0]
  35ffc2:	bd70      	pop	{r4, r5, r6, pc}
  35ffc4:	00313bd4 	.word	0x00313bd4
  35ffc8:	fff505c8 	.word	0xfff505c8
  35ffcc:	00002da8 	.word	0x00002da8
