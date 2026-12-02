/* _ZN7Widgets7MissionC1Ev
 * Widgets::Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59877
 * Address: 0x0035f959  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59877
 * Status: analysis listing
 */

0035f958 <_ZN7Widgets7MissionC1Ev>:
  35f958:	b570      	push	{r4, r5, r6, lr}
  35f95a:	4d08      	ldr	r5, [pc, #32]	(35f97c <_ZN7Widgets7MissionC1Ev+0x24>)
  35f95c:	4908      	ldr	r1, [pc, #32]	(35f980 <_ZN7Widgets7MissionC1Ev+0x28>)
  35f95e:	1c04      	adds	r4, r0, #0
  35f960:	447d      	add	r5, pc
  35f962:	1869      	adds	r1, r5, r1
  35f964:	f7ff fdc6 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f968:	4b06      	ldr	r3, [pc, #24]	(35f984 <_ZN7Widgets7MissionC1Ev+0x2c>)
  35f96a:	1c20      	adds	r0, r4, #0
  35f96c:	58eb      	ldr	r3, [r5, r3]
  35f96e:	3308      	adds	r3, #8
  35f970:	6023      	str	r3, [r4, #0]
  35f972:	2300      	movs	r3, #0
  35f974:	6163      	str	r3, [r4, #20]
  35f976:	61a3      	str	r3, [r4, #24]
  35f978:	bd70      	pop	{r4, r5, r6, pc}
  35f97a:	46c0      	nop			(mov r8, r8)
  35f97c:	00314224 	.word	0x00314224
  35f980:	fff50518 	.word	0xfff50518
  35f984:	00001780 	.word	0x00001780
