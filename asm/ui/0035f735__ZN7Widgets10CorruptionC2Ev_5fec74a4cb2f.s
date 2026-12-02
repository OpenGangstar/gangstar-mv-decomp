/* _ZN7Widgets10CorruptionC2Ev
 * Widgets::Corruption::Corruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70632
 * Address: 0x0035f735  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70632
 * Status: analysis listing
 */

0035f734 <_ZN7Widgets10CorruptionC2Ev>:
  35f734:	b570      	push	{r4, r5, r6, lr}
  35f736:	4c07      	ldr	r4, [pc, #28]	(35f754 <_ZN7Widgets10CorruptionC2Ev+0x20>)
  35f738:	4907      	ldr	r1, [pc, #28]	(35f758 <_ZN7Widgets10CorruptionC2Ev+0x24>)
  35f73a:	1c05      	adds	r5, r0, #0
  35f73c:	447c      	add	r4, pc
  35f73e:	1861      	adds	r1, r4, r1
  35f740:	f7ff fed8 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f744:	4b05      	ldr	r3, [pc, #20]	(35f75c <_ZN7Widgets10CorruptionC2Ev+0x28>)
  35f746:	1c28      	adds	r0, r5, #0
  35f748:	58e3      	ldr	r3, [r4, r3]
  35f74a:	3308      	adds	r3, #8
  35f74c:	602b      	str	r3, [r5, #0]
  35f74e:	2300      	movs	r3, #0
  35f750:	616b      	str	r3, [r5, #20]
  35f752:	bd70      	pop	{r4, r5, r6, pc}
  35f754:	00314448 	.word	0x00314448
  35f758:	fff504bc 	.word	0xfff504bc
  35f75c:	00002e14 	.word	0x00002e14
