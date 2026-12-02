/* _ZN7Widgets7VolumesC2Ev
 * Widgets::Volumes::Volumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71884
 * Address: 0x0035f7f1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71884
 * Status: analysis listing
 */

0035f7f0 <_ZN7Widgets7VolumesC2Ev>:
  35f7f0:	b570      	push	{r4, r5, r6, lr}
  35f7f2:	4c08      	ldr	r4, [pc, #32]	(35f814 <_ZN7Widgets7VolumesC2Ev+0x24>)
  35f7f4:	4908      	ldr	r1, [pc, #32]	(35f818 <_ZN7Widgets7VolumesC2Ev+0x28>)
  35f7f6:	1c05      	adds	r5, r0, #0
  35f7f8:	447c      	add	r4, pc
  35f7fa:	1861      	adds	r1, r4, r1
  35f7fc:	f7ff fe7a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f800:	4b06      	ldr	r3, [pc, #24]	(35f81c <_ZN7Widgets7VolumesC2Ev+0x2c>)
  35f802:	1c28      	adds	r0, r5, #0
  35f804:	58e3      	ldr	r3, [r4, r3]
  35f806:	3308      	adds	r3, #8
  35f808:	602b      	str	r3, [r5, #0]
  35f80a:	2302      	movs	r3, #2
  35f80c:	425b      	negs	r3, r3
  35f80e:	616b      	str	r3, [r5, #20]
  35f810:	bd70      	pop	{r4, r5, r6, pc}
  35f812:	46c0      	nop			(mov r8, r8)
  35f814:	0031438c 	.word	0x0031438c
  35f818:	fff504e0 	.word	0xfff504e0
  35f81c:	0000173c 	.word	0x0000173c
