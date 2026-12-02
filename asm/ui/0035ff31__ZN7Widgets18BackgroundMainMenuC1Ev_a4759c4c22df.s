/* _ZN7Widgets18BackgroundMainMenuC1Ev
 * Widgets::BackgroundMainMenu::BackgroundMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47606
 * Address: 0x0035ff31  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47606
 * Status: analysis listing
 */

0035ff30 <_ZN7Widgets18BackgroundMainMenuC1Ev>:
  35ff30:	b570      	push	{r4, r5, r6, lr}
  35ff32:	4c06      	ldr	r4, [pc, #24]	(35ff4c <_ZN7Widgets18BackgroundMainMenuC1Ev+0x1c>)
  35ff34:	4906      	ldr	r1, [pc, #24]	(35ff50 <_ZN7Widgets18BackgroundMainMenuC1Ev+0x20>)
  35ff36:	1c05      	adds	r5, r0, #0
  35ff38:	447c      	add	r4, pc
  35ff3a:	1861      	adds	r1, r4, r1
  35ff3c:	f7ff fada 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ff40:	4b04      	ldr	r3, [pc, #16]	(35ff54 <_ZN7Widgets18BackgroundMainMenuC1Ev+0x24>)
  35ff42:	1c28      	adds	r0, r5, #0
  35ff44:	58e3      	ldr	r3, [r4, r3]
  35ff46:	3308      	adds	r3, #8
  35ff48:	602b      	str	r3, [r5, #0]
  35ff4a:	bd70      	pop	{r4, r5, r6, pc}
  35ff4c:	00313c4c 	.word	0x00313c4c
  35ff50:	fff504fc 	.word	0xfff504fc
  35ff54:	00002d64 	.word	0x00002d64
