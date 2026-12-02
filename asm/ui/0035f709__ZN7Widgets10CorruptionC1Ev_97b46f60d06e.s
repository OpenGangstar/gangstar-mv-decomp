/* _ZN7Widgets10CorruptionC1Ev
 * Widgets::Corruption::Corruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58885
 * Address: 0x0035f709  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58885
 * Status: analysis listing
 */

0035f708 <_ZN7Widgets10CorruptionC1Ev>:
  35f708:	b570      	push	{r4, r5, r6, lr}
  35f70a:	4c07      	ldr	r4, [pc, #28]	(35f728 <_ZN7Widgets10CorruptionC1Ev+0x20>)
  35f70c:	4907      	ldr	r1, [pc, #28]	(35f72c <_ZN7Widgets10CorruptionC1Ev+0x24>)
  35f70e:	1c05      	adds	r5, r0, #0
  35f710:	447c      	add	r4, pc
  35f712:	1861      	adds	r1, r4, r1
  35f714:	f7ff feee 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f718:	4b05      	ldr	r3, [pc, #20]	(35f730 <_ZN7Widgets10CorruptionC1Ev+0x28>)
  35f71a:	1c28      	adds	r0, r5, #0
  35f71c:	58e3      	ldr	r3, [r4, r3]
  35f71e:	3308      	adds	r3, #8
  35f720:	602b      	str	r3, [r5, #0]
  35f722:	2300      	movs	r3, #0
  35f724:	616b      	str	r3, [r5, #20]
  35f726:	bd70      	pop	{r4, r5, r6, pc}
  35f728:	00314474 	.word	0x00314474
  35f72c:	fff504bc 	.word	0xfff504bc
  35f730:	00002e14 	.word	0x00002e14
