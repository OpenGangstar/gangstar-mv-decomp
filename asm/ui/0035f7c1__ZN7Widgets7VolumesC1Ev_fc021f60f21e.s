/* _ZN7Widgets7VolumesC1Ev
 * Widgets::Volumes::Volumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53497
 * Address: 0x0035f7c1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53497
 * Status: analysis listing
 */

0035f7c0 <_ZN7Widgets7VolumesC1Ev>:
  35f7c0:	b570      	push	{r4, r5, r6, lr}
  35f7c2:	4c08      	ldr	r4, [pc, #32]	(35f7e4 <_ZN7Widgets7VolumesC1Ev+0x24>)
  35f7c4:	4908      	ldr	r1, [pc, #32]	(35f7e8 <_ZN7Widgets7VolumesC1Ev+0x28>)
  35f7c6:	1c05      	adds	r5, r0, #0
  35f7c8:	447c      	add	r4, pc
  35f7ca:	1861      	adds	r1, r4, r1
  35f7cc:	f7ff fe92 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f7d0:	4b06      	ldr	r3, [pc, #24]	(35f7ec <_ZN7Widgets7VolumesC1Ev+0x2c>)
  35f7d2:	1c28      	adds	r0, r5, #0
  35f7d4:	58e3      	ldr	r3, [r4, r3]
  35f7d6:	3308      	adds	r3, #8
  35f7d8:	602b      	str	r3, [r5, #0]
  35f7da:	2302      	movs	r3, #2
  35f7dc:	425b      	negs	r3, r3
  35f7de:	616b      	str	r3, [r5, #20]
  35f7e0:	bd70      	pop	{r4, r5, r6, pc}
  35f7e2:	46c0      	nop			(mov r8, r8)
  35f7e4:	003143bc 	.word	0x003143bc
  35f7e8:	fff504e0 	.word	0xfff504e0
  35f7ec:	0000173c 	.word	0x0000173c
