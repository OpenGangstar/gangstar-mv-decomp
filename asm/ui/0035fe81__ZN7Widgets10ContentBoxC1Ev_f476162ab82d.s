/* _ZN7Widgets10ContentBoxC1Ev
 * Widgets::ContentBox::ContentBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68787
 * Address: 0x0035fe81  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68787
 * Status: analysis listing
 */

0035fe80 <_ZN7Widgets10ContentBoxC1Ev>:
  35fe80:	b570      	push	{r4, r5, r6, lr}
  35fe82:	4c06      	ldr	r4, [pc, #24]	(35fe9c <_ZN7Widgets10ContentBoxC1Ev+0x1c>)
  35fe84:	4906      	ldr	r1, [pc, #24]	(35fea0 <_ZN7Widgets10ContentBoxC1Ev+0x20>)
  35fe86:	1c05      	adds	r5, r0, #0
  35fe88:	447c      	add	r4, pc
  35fe8a:	1861      	adds	r1, r4, r1
  35fe8c:	f7ff fb32 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fe90:	4b04      	ldr	r3, [pc, #16]	(35fea4 <_ZN7Widgets10ContentBoxC1Ev+0x24>)
  35fe92:	1c28      	adds	r0, r5, #0
  35fe94:	58e3      	ldr	r3, [r4, r3]
  35fe96:	3308      	adds	r3, #8
  35fe98:	602b      	str	r3, [r5, #0]
  35fe9a:	bd70      	pop	{r4, r5, r6, pc}
  35fe9c:	00313cfc 	.word	0x00313cfc
  35fea0:	fff505a8 	.word	0xfff505a8
  35fea4:	00003630 	.word	0x00003630
