/* _ZN7Widgets18BackgroundMainMenuC2Ev
 * Widgets::BackgroundMainMenu::BackgroundMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55160
 * Address: 0x0035ff59  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55160
 * Status: analysis listing
 */

0035ff58 <_ZN7Widgets18BackgroundMainMenuC2Ev>:
  35ff58:	b570      	push	{r4, r5, r6, lr}
  35ff5a:	4c06      	ldr	r4, [pc, #24]	(35ff74 <_ZN7Widgets18BackgroundMainMenuC2Ev+0x1c>)
  35ff5c:	4906      	ldr	r1, [pc, #24]	(35ff78 <_ZN7Widgets18BackgroundMainMenuC2Ev+0x20>)
  35ff5e:	1c05      	adds	r5, r0, #0
  35ff60:	447c      	add	r4, pc
  35ff62:	1861      	adds	r1, r4, r1
  35ff64:	f7ff fac6 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ff68:	4b04      	ldr	r3, [pc, #16]	(35ff7c <_ZN7Widgets18BackgroundMainMenuC2Ev+0x24>)
  35ff6a:	1c28      	adds	r0, r5, #0
  35ff6c:	58e3      	ldr	r3, [r4, r3]
  35ff6e:	3308      	adds	r3, #8
  35ff70:	602b      	str	r3, [r5, #0]
  35ff72:	bd70      	pop	{r4, r5, r6, pc}
  35ff74:	00313c24 	.word	0x00313c24
  35ff78:	fff504fc 	.word	0xfff504fc
  35ff7c:	00002d64 	.word	0x00002d64
