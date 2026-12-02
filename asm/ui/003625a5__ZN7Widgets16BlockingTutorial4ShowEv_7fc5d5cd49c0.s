/* _ZN7Widgets16BlockingTutorial4ShowEv
 * Widgets::BlockingTutorial::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61826
 * Address: 0x003625a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61826
 * Status: analysis listing
 */

003625a4 <_ZN7Widgets16BlockingTutorial4ShowEv>:
  3625a4:	b570      	push	{r4, r5, r6, lr}
  3625a6:	4c06      	ldr	r4, [pc, #24]	(3625c0 <_ZN7Widgets16BlockingTutorial4ShowEv+0x1c>)
  3625a8:	1c05      	adds	r5, r0, #0
  3625aa:	f7ff ffe1 	bl	362570 <_ZN7Widgets8Tutorial4ShowEv>
  3625ae:	4905      	ldr	r1, [pc, #20]	(3625c4 <_ZN7Widgets16BlockingTutorial4ShowEv+0x20>)
  3625b0:	447c      	add	r4, pc
  3625b2:	68a8      	ldr	r0, [r5, #8]
  3625b4:	1861      	adds	r1, r4, r1
  3625b6:	2200      	movs	r2, #0
  3625b8:	f04f f9bc 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3625bc:	bd70      	pop	{r4, r5, r6, pc}
  3625be:	46c0      	nop			(mov r8, r8)
  3625c0:	003115d4 	.word	0x003115d4
  3625c4:	fff50ff0 	.word	0xfff50ff0
