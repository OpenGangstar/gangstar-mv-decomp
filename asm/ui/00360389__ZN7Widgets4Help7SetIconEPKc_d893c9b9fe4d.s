/* _ZN7Widgets4Help7SetIconEPKc
 * Widgets::Help::SetIcon(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50621
 * Address: 0x00360389  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50621
 * Status: analysis listing
 */

00360388 <_ZN7Widgets4Help7SetIconEPKc>:
  360388:	b510      	push	{r4, lr}
  36038a:	4b05      	ldr	r3, [pc, #20]	(3603a0 <_ZN7Widgets4Help7SetIconEPKc+0x18>)
  36038c:	1c0a      	adds	r2, r1, #0
  36038e:	4905      	ldr	r1, [pc, #20]	(3603a4 <_ZN7Widgets4Help7SetIconEPKc+0x1c>)
  360390:	447b      	add	r3, pc
  360392:	6880      	ldr	r0, [r0, #8]
  360394:	1859      	adds	r1, r3, r1
  360396:	2300      	movs	r3, #0
  360398:	f053 f9d2 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  36039c:	bd10      	pop	{r4, pc}
  36039e:	46c0      	nop			(mov r8, r8)
  3603a0:	003137f4 	.word	0x003137f4
  3603a4:	fff50654 	.word	0xfff50654
