/* _ZN7Widgets17BackgroundDemoBuyC1Ev
 * Widgets::BackgroundDemoBuy::BackgroundDemoBuy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65141
 * Address: 0x0035f8b9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65141
 * Status: analysis listing
 */

0035f8b8 <_ZN7Widgets17BackgroundDemoBuyC1Ev>:
  35f8b8:	b570      	push	{r4, r5, r6, lr}
  35f8ba:	4c06      	ldr	r4, [pc, #24]	(35f8d4 <_ZN7Widgets17BackgroundDemoBuyC1Ev+0x1c>)
  35f8bc:	4906      	ldr	r1, [pc, #24]	(35f8d8 <_ZN7Widgets17BackgroundDemoBuyC1Ev+0x20>)
  35f8be:	1c05      	adds	r5, r0, #0
  35f8c0:	447c      	add	r4, pc
  35f8c2:	1861      	adds	r1, r4, r1
  35f8c4:	f7ff fe16 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f8c8:	4b04      	ldr	r3, [pc, #16]	(35f8dc <_ZN7Widgets17BackgroundDemoBuyC1Ev+0x24>)
  35f8ca:	1c28      	adds	r0, r5, #0
  35f8cc:	58e3      	ldr	r3, [r4, r3]
  35f8ce:	3308      	adds	r3, #8
  35f8d0:	602b      	str	r3, [r5, #0]
  35f8d2:	bd70      	pop	{r4, r5, r6, pc}
  35f8d4:	003142c4 	.word	0x003142c4
  35f8d8:	fff504fc 	.word	0xfff504fc
  35f8dc:	00001e08 	.word	0x00001e08
