/* _ZN7Widgets8LanguageC1Ev
 * Widgets::Language::Language()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47350
 * Address: 0x0035f6b1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47350
 * Status: analysis listing
 */

0035f6b0 <_ZN7Widgets8LanguageC1Ev>:
  35f6b0:	b570      	push	{r4, r5, r6, lr}
  35f6b2:	4c07      	ldr	r4, [pc, #28]	(35f6d0 <_ZN7Widgets8LanguageC1Ev+0x20>)
  35f6b4:	4907      	ldr	r1, [pc, #28]	(35f6d4 <_ZN7Widgets8LanguageC1Ev+0x24>)
  35f6b6:	1c05      	adds	r5, r0, #0
  35f6b8:	447c      	add	r4, pc
  35f6ba:	1861      	adds	r1, r4, r1
  35f6bc:	f7ff ff1a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f6c0:	4b05      	ldr	r3, [pc, #20]	(35f6d8 <_ZN7Widgets8LanguageC1Ev+0x28>)
  35f6c2:	1c28      	adds	r0, r5, #0
  35f6c4:	58e3      	ldr	r3, [r4, r3]
  35f6c6:	3308      	adds	r3, #8
  35f6c8:	602b      	str	r3, [r5, #0]
  35f6ca:	2300      	movs	r3, #0
  35f6cc:	616b      	str	r3, [r5, #20]
  35f6ce:	bd70      	pop	{r4, r5, r6, pc}
  35f6d0:	003144cc 	.word	0x003144cc
  35f6d4:	fff504ac 	.word	0xfff504ac
  35f6d8:	00002840 	.word	0x00002840
