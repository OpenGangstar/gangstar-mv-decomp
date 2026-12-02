/* _ZN7Widgets11GameSettingC2Ev
 * Widgets::GameSetting::GameSetting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47402
 * Address: 0x0035f681  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47402
 * Status: analysis listing
 */

0035f680 <_ZN7Widgets11GameSettingC2Ev>:
  35f680:	b570      	push	{r4, r5, r6, lr}
  35f682:	4d08      	ldr	r5, [pc, #32]	(35f6a4 <_ZN7Widgets11GameSettingC2Ev+0x24>)
  35f684:	4908      	ldr	r1, [pc, #32]	(35f6a8 <_ZN7Widgets11GameSettingC2Ev+0x28>)
  35f686:	1c04      	adds	r4, r0, #0
  35f688:	447d      	add	r5, pc
  35f68a:	1869      	adds	r1, r5, r1
  35f68c:	f7ff ff32 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f690:	4b06      	ldr	r3, [pc, #24]	(35f6ac <_ZN7Widgets11GameSettingC2Ev+0x2c>)
  35f692:	1c20      	adds	r0, r4, #0
  35f694:	58eb      	ldr	r3, [r5, r3]
  35f696:	3308      	adds	r3, #8
  35f698:	6023      	str	r3, [r4, #0]
  35f69a:	2301      	movs	r3, #1
  35f69c:	425b      	negs	r3, r3
  35f69e:	6163      	str	r3, [r4, #20]
  35f6a0:	61a3      	str	r3, [r4, #24]
  35f6a2:	bd70      	pop	{r4, r5, r6, pc}
  35f6a4:	003144fc 	.word	0x003144fc
  35f6a8:	fff50498 	.word	0xfff50498
  35f6ac:	0000187c 	.word	0x0000187c
