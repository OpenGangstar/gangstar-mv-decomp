/* _ZN7Widgets11GameSettingC1Ev
 * Widgets::GameSetting::GameSetting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53105
 * Address: 0x0035f651  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53105
 * Status: analysis listing
 */

0035f650 <_ZN7Widgets11GameSettingC1Ev>:
  35f650:	b570      	push	{r4, r5, r6, lr}
  35f652:	4d08      	ldr	r5, [pc, #32]	(35f674 <_ZN7Widgets11GameSettingC1Ev+0x24>)
  35f654:	4908      	ldr	r1, [pc, #32]	(35f678 <_ZN7Widgets11GameSettingC1Ev+0x28>)
  35f656:	1c04      	adds	r4, r0, #0
  35f658:	447d      	add	r5, pc
  35f65a:	1869      	adds	r1, r5, r1
  35f65c:	f7ff ff4a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f660:	4b06      	ldr	r3, [pc, #24]	(35f67c <_ZN7Widgets11GameSettingC1Ev+0x2c>)
  35f662:	1c20      	adds	r0, r4, #0
  35f664:	58eb      	ldr	r3, [r5, r3]
  35f666:	3308      	adds	r3, #8
  35f668:	6023      	str	r3, [r4, #0]
  35f66a:	2301      	movs	r3, #1
  35f66c:	425b      	negs	r3, r3
  35f66e:	6163      	str	r3, [r4, #20]
  35f670:	61a3      	str	r3, [r4, #24]
  35f672:	bd70      	pop	{r4, r5, r6, pc}
  35f674:	0031452c 	.word	0x0031452c
  35f678:	fff50498 	.word	0xfff50498
  35f67c:	0000187c 	.word	0x0000187c
