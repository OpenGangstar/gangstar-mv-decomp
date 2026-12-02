/* _ZN7Widgets7ConfirmC1EPKc
 * Widgets::Confirm::Confirm(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48671
 * Address: 0x0035fcc1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48671
 * Status: analysis listing
 */

0035fcc0 <_ZN7Widgets7ConfirmC1EPKc>:
  35fcc0:	b570      	push	{r4, r5, r6, lr}
  35fcc2:	4c05      	ldr	r4, [pc, #20]	(35fcd8 <_ZN7Widgets7ConfirmC1EPKc+0x18>)
  35fcc4:	1c05      	adds	r5, r0, #0
  35fcc6:	f7ff ffeb 	bl	35fca0 <_ZN7Widgets6DialogC2EPKc>
  35fcca:	4b04      	ldr	r3, [pc, #16]	(35fcdc <_ZN7Widgets7ConfirmC1EPKc+0x1c>)
  35fccc:	447c      	add	r4, pc
  35fcce:	1c28      	adds	r0, r5, #0
  35fcd0:	58e3      	ldr	r3, [r4, r3]
  35fcd2:	3308      	adds	r3, #8
  35fcd4:	602b      	str	r3, [r5, #0]
  35fcd6:	bd70      	pop	{r4, r5, r6, pc}
  35fcd8:	00313eb8 	.word	0x00313eb8
  35fcdc:	00001a5c 	.word	0x00001a5c
