/* _ZN7Widgets11Achievement7SetIconEPKc
 * Widgets::Achievement::SetIcon(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62517
 * Address: 0x0036043d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62517
 * Status: analysis listing
 */

0036043c <_ZN7Widgets11Achievement7SetIconEPKc>:
  36043c:	b510      	push	{r4, lr}
  36043e:	4b05      	ldr	r3, [pc, #20]	(360454 <_ZN7Widgets11Achievement7SetIconEPKc+0x18>)
  360440:	1c0a      	adds	r2, r1, #0
  360442:	4905      	ldr	r1, [pc, #20]	(360458 <_ZN7Widgets11Achievement7SetIconEPKc+0x1c>)
  360444:	447b      	add	r3, pc
  360446:	6880      	ldr	r0, [r0, #8]
  360448:	1859      	adds	r1, r3, r1
  36044a:	2300      	movs	r3, #0
  36044c:	f053 f978 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  360450:	bd10      	pop	{r4, pc}
  360452:	46c0      	nop			(mov r8, r8)
  360454:	00313740 	.word	0x00313740
  360458:	fff5069c 	.word	0xfff5069c
