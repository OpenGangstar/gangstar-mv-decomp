/* _ZN7Widgets6ArrowsC1Ev
 * Widgets::Arrows::Arrows()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52114
 * Address: 0x0035fa09  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52114
 * Status: analysis listing
 */

0035fa08 <_ZN7Widgets6ArrowsC1Ev>:
  35fa08:	b570      	push	{r4, r5, r6, lr}
  35fa0a:	4d08      	ldr	r5, [pc, #32]	(35fa2c <_ZN7Widgets6ArrowsC1Ev+0x24>)
  35fa0c:	4908      	ldr	r1, [pc, #32]	(35fa30 <_ZN7Widgets6ArrowsC1Ev+0x28>)
  35fa0e:	1c04      	adds	r4, r0, #0
  35fa10:	447d      	add	r5, pc
  35fa12:	1869      	adds	r1, r5, r1
  35fa14:	f7ff fd6e 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fa18:	4b06      	ldr	r3, [pc, #24]	(35fa34 <_ZN7Widgets6ArrowsC1Ev+0x2c>)
  35fa1a:	1c20      	adds	r0, r4, #0
  35fa1c:	58eb      	ldr	r3, [r5, r3]
  35fa1e:	3308      	adds	r3, #8
  35fa20:	6023      	str	r3, [r4, #0]
  35fa22:	2300      	movs	r3, #0
  35fa24:	6163      	str	r3, [r4, #20]
  35fa26:	61a3      	str	r3, [r4, #24]
  35fa28:	bd70      	pop	{r4, r5, r6, pc}
  35fa2a:	46c0      	nop			(mov r8, r8)
  35fa2c:	00314174 	.word	0x00314174
  35fa30:	fff50534 	.word	0xfff50534
  35fa34:	00003220 	.word	0x00003220
