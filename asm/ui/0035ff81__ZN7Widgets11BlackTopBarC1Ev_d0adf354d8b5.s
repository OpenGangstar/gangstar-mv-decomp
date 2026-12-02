/* _ZN7Widgets11BlackTopBarC1Ev
 * Widgets::BlackTopBar::BlackTopBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68681
 * Address: 0x0035ff81  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68681
 * Status: analysis listing
 */

0035ff80 <_ZN7Widgets11BlackTopBarC1Ev>:
  35ff80:	b570      	push	{r4, r5, r6, lr}
  35ff82:	4c06      	ldr	r4, [pc, #24]	(35ff9c <_ZN7Widgets11BlackTopBarC1Ev+0x1c>)
  35ff84:	4906      	ldr	r1, [pc, #24]	(35ffa0 <_ZN7Widgets11BlackTopBarC1Ev+0x20>)
  35ff86:	1c05      	adds	r5, r0, #0
  35ff88:	447c      	add	r4, pc
  35ff8a:	1861      	adds	r1, r4, r1
  35ff8c:	f7ff fab2 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ff90:	4b04      	ldr	r3, [pc, #16]	(35ffa4 <_ZN7Widgets11BlackTopBarC1Ev+0x24>)
  35ff92:	1c28      	adds	r0, r5, #0
  35ff94:	58e3      	ldr	r3, [r4, r3]
  35ff96:	3308      	adds	r3, #8
  35ff98:	602b      	str	r3, [r5, #0]
  35ff9a:	bd70      	pop	{r4, r5, r6, pc}
  35ff9c:	00313bfc 	.word	0x00313bfc
  35ffa0:	fff505c8 	.word	0xfff505c8
  35ffa4:	00002da8 	.word	0x00002da8
