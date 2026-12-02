/* _ZN7Widgets6DialogC2EPKc
 * Widgets::Dialog::Dialog(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68346
 * Address: 0x0035fca1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68346
 * Status: analysis listing
 */

0035fca0 <_ZN7Widgets6DialogC2EPKc>:
  35fca0:	b570      	push	{r4, r5, r6, lr}
  35fca2:	4c05      	ldr	r4, [pc, #20]	(35fcb8 <_ZN7Widgets6DialogC2EPKc+0x18>)
  35fca4:	1c05      	adds	r5, r0, #0
  35fca6:	f7ff fc25 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fcaa:	4b04      	ldr	r3, [pc, #16]	(35fcbc <_ZN7Widgets6DialogC2EPKc+0x1c>)
  35fcac:	447c      	add	r4, pc
  35fcae:	1c28      	adds	r0, r5, #0
  35fcb0:	58e3      	ldr	r3, [r4, r3]
  35fcb2:	3308      	adds	r3, #8
  35fcb4:	602b      	str	r3, [r5, #0]
  35fcb6:	bd70      	pop	{r4, r5, r6, pc}
  35fcb8:	00313ed8 	.word	0x00313ed8
  35fcbc:	00002e9c 	.word	0x00002e9c
