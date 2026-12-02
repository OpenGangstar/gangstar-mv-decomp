/* _ZN7Widgets16BackgroundInGameC2Ev
 * Widgets::BackgroundInGame::BackgroundInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56637
 * Address: 0x0035fff9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56637
 * Status: analysis listing
 */

0035fff8 <_ZN7Widgets16BackgroundInGameC2Ev>:
  35fff8:	b570      	push	{r4, r5, r6, lr}
  35fffa:	4c06      	ldr	r4, [pc, #24]	(360014 <_ZN7Widgets16BackgroundInGameC2Ev+0x1c>)
  35fffc:	4906      	ldr	r1, [pc, #24]	(360018 <_ZN7Widgets16BackgroundInGameC2Ev+0x20>)
  35fffe:	1c05      	adds	r5, r0, #0
  360000:	447c      	add	r4, pc
  360002:	1861      	adds	r1, r4, r1
  360004:	f7ff fa76 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  360008:	4b04      	ldr	r3, [pc, #16]	(36001c <_ZN7Widgets16BackgroundInGameC2Ev+0x24>)
  36000a:	1c28      	adds	r0, r5, #0
  36000c:	58e3      	ldr	r3, [r4, r3]
  36000e:	3308      	adds	r3, #8
  360010:	602b      	str	r3, [r5, #0]
  360012:	bd70      	pop	{r4, r5, r6, pc}
  360014:	00313b84 	.word	0x00313b84
  360018:	fff505d0 	.word	0xfff505d0
  36001c:	0000090c 	.word	0x0000090c
