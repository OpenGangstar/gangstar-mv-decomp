/* _ZN7Widgets7ConfirmC2EPKc
 * Widgets::Confirm::Confirm(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67456
 * Address: 0x0035fce1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67456
 * Status: analysis listing
 */

0035fce0 <_ZN7Widgets7ConfirmC2EPKc>:
  35fce0:	b570      	push	{r4, r5, r6, lr}
  35fce2:	4c05      	ldr	r4, [pc, #20]	(35fcf8 <_ZN7Widgets7ConfirmC2EPKc+0x18>)
  35fce4:	1c05      	adds	r5, r0, #0
  35fce6:	f7ff ffdb 	bl	35fca0 <_ZN7Widgets6DialogC2EPKc>
  35fcea:	4b04      	ldr	r3, [pc, #16]	(35fcfc <_ZN7Widgets7ConfirmC2EPKc+0x1c>)
  35fcec:	447c      	add	r4, pc
  35fcee:	1c28      	adds	r0, r5, #0
  35fcf0:	58e3      	ldr	r3, [r4, r3]
  35fcf2:	3308      	adds	r3, #8
  35fcf4:	602b      	str	r3, [r5, #0]
  35fcf6:	bd70      	pop	{r4, r5, r6, pc}
  35fcf8:	00313e98 	.word	0x00313e98
  35fcfc:	00001a5c 	.word	0x00001a5c
