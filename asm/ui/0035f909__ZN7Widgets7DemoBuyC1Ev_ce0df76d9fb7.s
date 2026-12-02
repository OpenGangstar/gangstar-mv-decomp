/* _ZN7Widgets7DemoBuyC1Ev
 * Widgets::DemoBuy::DemoBuy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49260
 * Address: 0x0035f909  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49260
 * Status: analysis listing
 */

0035f908 <_ZN7Widgets7DemoBuyC1Ev>:
  35f908:	b570      	push	{r4, r5, r6, lr}
  35f90a:	4c06      	ldr	r4, [pc, #24]	(35f924 <_ZN7Widgets7DemoBuyC1Ev+0x1c>)
  35f90c:	4906      	ldr	r1, [pc, #24]	(35f928 <_ZN7Widgets7DemoBuyC1Ev+0x20>)
  35f90e:	1c05      	adds	r5, r0, #0
  35f910:	447c      	add	r4, pc
  35f912:	1861      	adds	r1, r4, r1
  35f914:	f7ff fdee 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f918:	4b04      	ldr	r3, [pc, #16]	(35f92c <_ZN7Widgets7DemoBuyC1Ev+0x24>)
  35f91a:	1c28      	adds	r0, r5, #0
  35f91c:	58e3      	ldr	r3, [r4, r3]
  35f91e:	3308      	adds	r3, #8
  35f920:	602b      	str	r3, [r5, #0]
  35f922:	bd70      	pop	{r4, r5, r6, pc}
  35f924:	00314274 	.word	0x00314274
  35f928:	fff5050c 	.word	0xfff5050c
  35f92c:	00001a14 	.word	0x00001a14
