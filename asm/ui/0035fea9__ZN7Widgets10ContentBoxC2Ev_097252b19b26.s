/* _ZN7Widgets10ContentBoxC2Ev
 * Widgets::ContentBox::ContentBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55119
 * Address: 0x0035fea9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55119
 * Status: analysis listing
 */

0035fea8 <_ZN7Widgets10ContentBoxC2Ev>:
  35fea8:	b570      	push	{r4, r5, r6, lr}
  35feaa:	4c06      	ldr	r4, [pc, #24]	(35fec4 <_ZN7Widgets10ContentBoxC2Ev+0x1c>)
  35feac:	4906      	ldr	r1, [pc, #24]	(35fec8 <_ZN7Widgets10ContentBoxC2Ev+0x20>)
  35feae:	1c05      	adds	r5, r0, #0
  35feb0:	447c      	add	r4, pc
  35feb2:	1861      	adds	r1, r4, r1
  35feb4:	f7ff fb1e 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35feb8:	4b04      	ldr	r3, [pc, #16]	(35fecc <_ZN7Widgets10ContentBoxC2Ev+0x24>)
  35feba:	1c28      	adds	r0, r5, #0
  35febc:	58e3      	ldr	r3, [r4, r3]
  35febe:	3308      	adds	r3, #8
  35fec0:	602b      	str	r3, [r5, #0]
  35fec2:	bd70      	pop	{r4, r5, r6, pc}
  35fec4:	00313cd4 	.word	0x00313cd4
  35fec8:	fff505a8 	.word	0xfff505a8
  35fecc:	00003630 	.word	0x00003630
