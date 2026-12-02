/* _ZN7Widgets5TitleC1Ev
 * Widgets::Title::Title()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52315
 * Address: 0x0035fed1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52315
 * Status: analysis listing
 */

0035fed0 <_ZN7Widgets5TitleC1Ev>:
  35fed0:	b570      	push	{r4, r5, r6, lr}
  35fed2:	4c08      	ldr	r4, [pc, #32]	(35fef4 <_ZN7Widgets5TitleC1Ev+0x24>)
  35fed4:	4908      	ldr	r1, [pc, #32]	(35fef8 <_ZN7Widgets5TitleC1Ev+0x28>)
  35fed6:	1c05      	adds	r5, r0, #0
  35fed8:	447c      	add	r4, pc
  35feda:	1861      	adds	r1, r4, r1
  35fedc:	f7ff fb0a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fee0:	4b06      	ldr	r3, [pc, #24]	(35fefc <_ZN7Widgets5TitleC1Ev+0x2c>)
  35fee2:	1c28      	adds	r0, r5, #0
  35fee4:	58e3      	ldr	r3, [r4, r3]
  35fee6:	3308      	adds	r3, #8
  35fee8:	602b      	str	r3, [r5, #0]
  35feea:	2301      	movs	r3, #1
  35feec:	425b      	negs	r3, r3
  35feee:	616b      	str	r3, [r5, #20]
  35fef0:	bd70      	pop	{r4, r5, r6, pc}
  35fef2:	46c0      	nop			(mov r8, r8)
  35fef4:	00313cac 	.word	0x00313cac
  35fef8:	fff505bc 	.word	0xfff505bc
  35fefc:	00001888 	.word	0x00001888
