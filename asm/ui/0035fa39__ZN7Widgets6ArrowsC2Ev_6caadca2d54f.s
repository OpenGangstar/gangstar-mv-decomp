/* _ZN7Widgets6ArrowsC2Ev
 * Widgets::Arrows::Arrows()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58043
 * Address: 0x0035fa39  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58043
 * Status: analysis listing
 */

0035fa38 <_ZN7Widgets6ArrowsC2Ev>:
  35fa38:	b570      	push	{r4, r5, r6, lr}
  35fa3a:	4d08      	ldr	r5, [pc, #32]	(35fa5c <_ZN7Widgets6ArrowsC2Ev+0x24>)
  35fa3c:	4908      	ldr	r1, [pc, #32]	(35fa60 <_ZN7Widgets6ArrowsC2Ev+0x28>)
  35fa3e:	1c04      	adds	r4, r0, #0
  35fa40:	447d      	add	r5, pc
  35fa42:	1869      	adds	r1, r5, r1
  35fa44:	f7ff fd56 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fa48:	4b06      	ldr	r3, [pc, #24]	(35fa64 <_ZN7Widgets6ArrowsC2Ev+0x2c>)
  35fa4a:	1c20      	adds	r0, r4, #0
  35fa4c:	58eb      	ldr	r3, [r5, r3]
  35fa4e:	3308      	adds	r3, #8
  35fa50:	6023      	str	r3, [r4, #0]
  35fa52:	2300      	movs	r3, #0
  35fa54:	6163      	str	r3, [r4, #20]
  35fa56:	61a3      	str	r3, [r4, #24]
  35fa58:	bd70      	pop	{r4, r5, r6, pc}
  35fa5a:	46c0      	nop			(mov r8, r8)
  35fa5c:	00314144 	.word	0x00314144
  35fa60:	fff50534 	.word	0xfff50534
  35fa64:	00003220 	.word	0x00003220
