/* _ZN7Widgets7MissionC2Ev
 * Widgets::Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55425
 * Address: 0x0035f989  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55425
 * Status: analysis listing
 */

0035f988 <_ZN7Widgets7MissionC2Ev>:
  35f988:	b570      	push	{r4, r5, r6, lr}
  35f98a:	4d08      	ldr	r5, [pc, #32]	(35f9ac <_ZN7Widgets7MissionC2Ev+0x24>)
  35f98c:	4908      	ldr	r1, [pc, #32]	(35f9b0 <_ZN7Widgets7MissionC2Ev+0x28>)
  35f98e:	1c04      	adds	r4, r0, #0
  35f990:	447d      	add	r5, pc
  35f992:	1869      	adds	r1, r5, r1
  35f994:	f7ff fdae 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f998:	4b06      	ldr	r3, [pc, #24]	(35f9b4 <_ZN7Widgets7MissionC2Ev+0x2c>)
  35f99a:	1c20      	adds	r0, r4, #0
  35f99c:	58eb      	ldr	r3, [r5, r3]
  35f99e:	3308      	adds	r3, #8
  35f9a0:	6023      	str	r3, [r4, #0]
  35f9a2:	2300      	movs	r3, #0
  35f9a4:	6163      	str	r3, [r4, #20]
  35f9a6:	61a3      	str	r3, [r4, #24]
  35f9a8:	bd70      	pop	{r4, r5, r6, pc}
  35f9aa:	46c0      	nop			(mov r8, r8)
  35f9ac:	003141f4 	.word	0x003141f4
  35f9b0:	fff50518 	.word	0xfff50518
  35f9b4:	00001780 	.word	0x00001780
