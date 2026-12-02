/* _ZN7Widgets16BackgroundInGameC1Ev
 * Widgets::BackgroundInGame::BackgroundInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48556
 * Address: 0x0035ffd1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48556
 * Status: analysis listing
 */

0035ffd0 <_ZN7Widgets16BackgroundInGameC1Ev>:
  35ffd0:	b570      	push	{r4, r5, r6, lr}
  35ffd2:	4c06      	ldr	r4, [pc, #24]	(35ffec <_ZN7Widgets16BackgroundInGameC1Ev+0x1c>)
  35ffd4:	4906      	ldr	r1, [pc, #24]	(35fff0 <_ZN7Widgets16BackgroundInGameC1Ev+0x20>)
  35ffd6:	1c05      	adds	r5, r0, #0
  35ffd8:	447c      	add	r4, pc
  35ffda:	1861      	adds	r1, r4, r1
  35ffdc:	f7ff fa8a 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ffe0:	4b04      	ldr	r3, [pc, #16]	(35fff4 <_ZN7Widgets16BackgroundInGameC1Ev+0x24>)
  35ffe2:	1c28      	adds	r0, r5, #0
  35ffe4:	58e3      	ldr	r3, [r4, r3]
  35ffe6:	3308      	adds	r3, #8
  35ffe8:	602b      	str	r3, [r5, #0]
  35ffea:	bd70      	pop	{r4, r5, r6, pc}
  35ffec:	00313bac 	.word	0x00313bac
  35fff0:	fff505d0 	.word	0xfff505d0
  35fff4:	0000090c 	.word	0x0000090c
