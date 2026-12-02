/* _ZN7Widgets6IGMenu9GoToFrameEPKc
 * Widgets::IGMenu::GoToFrame(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47317
 * Address: 0x0036041d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47317
 * Status: analysis listing
 */

0036041c <_ZN7Widgets6IGMenu9GoToFrameEPKc>:
  36041c:	b510      	push	{r4, lr}
  36041e:	4b05      	ldr	r3, [pc, #20]	(360434 <_ZN7Widgets6IGMenu9GoToFrameEPKc+0x18>)
  360420:	1c0a      	adds	r2, r1, #0
  360422:	4905      	ldr	r1, [pc, #20]	(360438 <_ZN7Widgets6IGMenu9GoToFrameEPKc+0x1c>)
  360424:	447b      	add	r3, pc
  360426:	6880      	ldr	r0, [r0, #8]
  360428:	1859      	adds	r1, r3, r1
  36042a:	2300      	movs	r3, #0
  36042c:	f053 f988 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  360430:	bd10      	pop	{r4, pc}
  360432:	46c0      	nop			(mov r8, r8)
  360434:	00313760 	.word	0x00313760
  360438:	fff50680 	.word	0xfff50680
