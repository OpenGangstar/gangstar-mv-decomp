/* _ZN7Widgets7DemoBuyC2Ev
 * Widgets::DemoBuy::DemoBuy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70624
 * Address: 0x0035f931  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70624
 * Status: analysis listing
 */

0035f930 <_ZN7Widgets7DemoBuyC2Ev>:
  35f930:	b570      	push	{r4, r5, r6, lr}
  35f932:	4c06      	ldr	r4, [pc, #24]	(35f94c <_ZN7Widgets7DemoBuyC2Ev+0x1c>)
  35f934:	4906      	ldr	r1, [pc, #24]	(35f950 <_ZN7Widgets7DemoBuyC2Ev+0x20>)
  35f936:	1c05      	adds	r5, r0, #0
  35f938:	447c      	add	r4, pc
  35f93a:	1861      	adds	r1, r4, r1
  35f93c:	f7ff fdda 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f940:	4b04      	ldr	r3, [pc, #16]	(35f954 <_ZN7Widgets7DemoBuyC2Ev+0x24>)
  35f942:	1c28      	adds	r0, r5, #0
  35f944:	58e3      	ldr	r3, [r4, r3]
  35f946:	3308      	adds	r3, #8
  35f948:	602b      	str	r3, [r5, #0]
  35f94a:	bd70      	pop	{r4, r5, r6, pc}
  35f94c:	0031424c 	.word	0x0031424c
  35f950:	fff5050c 	.word	0xfff5050c
  35f954:	00001a14 	.word	0x00001a14
