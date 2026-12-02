/* _ZN7Widgets17BackgroundDemoBuyC2Ev
 * Widgets::BackgroundDemoBuy::BackgroundDemoBuy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63870
 * Address: 0x0035f8e1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63870
 * Status: analysis listing
 */

0035f8e0 <_ZN7Widgets17BackgroundDemoBuyC2Ev>:
  35f8e0:	b570      	push	{r4, r5, r6, lr}
  35f8e2:	4c06      	ldr	r4, [pc, #24]	(35f8fc <_ZN7Widgets17BackgroundDemoBuyC2Ev+0x1c>)
  35f8e4:	4906      	ldr	r1, [pc, #24]	(35f900 <_ZN7Widgets17BackgroundDemoBuyC2Ev+0x20>)
  35f8e6:	1c05      	adds	r5, r0, #0
  35f8e8:	447c      	add	r4, pc
  35f8ea:	1861      	adds	r1, r4, r1
  35f8ec:	f7ff fe02 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f8f0:	4b04      	ldr	r3, [pc, #16]	(35f904 <_ZN7Widgets17BackgroundDemoBuyC2Ev+0x24>)
  35f8f2:	1c28      	adds	r0, r5, #0
  35f8f4:	58e3      	ldr	r3, [r4, r3]
  35f8f6:	3308      	adds	r3, #8
  35f8f8:	602b      	str	r3, [r5, #0]
  35f8fa:	bd70      	pop	{r4, r5, r6, pc}
  35f8fc:	0031429c 	.word	0x0031429c
  35f900:	fff504fc 	.word	0xfff504fc
  35f904:	00001e08 	.word	0x00001e08
