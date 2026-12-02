/* _ZN7Widgets6DialogC1EPKc
 * Widgets::Dialog::Dialog(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64214
 * Address: 0x0035fc81  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64214
 * Status: analysis listing
 */

0035fc80 <_ZN7Widgets6DialogC1EPKc>:
  35fc80:	b570      	push	{r4, r5, r6, lr}
  35fc82:	4c05      	ldr	r4, [pc, #20]	(35fc98 <_ZN7Widgets6DialogC1EPKc+0x18>)
  35fc84:	1c05      	adds	r5, r0, #0
  35fc86:	f7ff fc35 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fc8a:	4b04      	ldr	r3, [pc, #16]	(35fc9c <_ZN7Widgets6DialogC1EPKc+0x1c>)
  35fc8c:	447c      	add	r4, pc
  35fc8e:	1c28      	adds	r0, r5, #0
  35fc90:	58e3      	ldr	r3, [r4, r3]
  35fc92:	3308      	adds	r3, #8
  35fc94:	602b      	str	r3, [r5, #0]
  35fc96:	bd70      	pop	{r4, r5, r6, pc}
  35fc98:	00313ef8 	.word	0x00313ef8
  35fc9c:	00002e9c 	.word	0x00002e9c
