/* _ZN7Widgets8LanguageC2Ev
 * Widgets::Language::Language()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61575
 * Address: 0x0035f6dd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61575
 * Status: analysis listing
 */

0035f6dc <_ZN7Widgets8LanguageC2Ev>:
  35f6dc:	b570      	push	{r4, r5, r6, lr}
  35f6de:	4c07      	ldr	r4, [pc, #28]	(35f6fc <_ZN7Widgets8LanguageC2Ev+0x20>)
  35f6e0:	4907      	ldr	r1, [pc, #28]	(35f700 <_ZN7Widgets8LanguageC2Ev+0x24>)
  35f6e2:	1c05      	adds	r5, r0, #0
  35f6e4:	447c      	add	r4, pc
  35f6e6:	1861      	adds	r1, r4, r1
  35f6e8:	f7ff ff04 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f6ec:	4b05      	ldr	r3, [pc, #20]	(35f704 <_ZN7Widgets8LanguageC2Ev+0x28>)
  35f6ee:	1c28      	adds	r0, r5, #0
  35f6f0:	58e3      	ldr	r3, [r4, r3]
  35f6f2:	3308      	adds	r3, #8
  35f6f4:	602b      	str	r3, [r5, #0]
  35f6f6:	2300      	movs	r3, #0
  35f6f8:	616b      	str	r3, [r5, #20]
  35f6fa:	bd70      	pop	{r4, r5, r6, pc}
  35f6fc:	003144a0 	.word	0x003144a0
  35f700:	fff504ac 	.word	0xfff504ac
  35f704:	00002840 	.word	0x00002840
