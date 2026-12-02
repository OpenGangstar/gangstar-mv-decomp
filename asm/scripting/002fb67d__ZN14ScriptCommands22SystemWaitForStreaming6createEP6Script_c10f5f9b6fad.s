/* _ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script
 * ScriptCommands::SystemWaitForStreaming::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53726
 * Address: 0x002fb67d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53726
 * Status: analysis listing
 */

002fb67c <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script>:
  2fb67c:	b570      	push	{r4, r5, r6, lr}
  2fb67e:	4b08      	ldr	r3, [pc, #32]	(2fb6a0 <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script+0x24>)
  2fb680:	4908      	ldr	r1, [pc, #32]	(2fb6a4 <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script+0x28>)
  2fb682:	1c05      	adds	r5, r0, #0
  2fb684:	447b      	add	r3, pc
  2fb686:	1859      	adds	r1, r3, r1
  2fb688:	4a07      	ldr	r2, [pc, #28]	(2fb6a8 <_ZN14ScriptCommands22SystemWaitForStreaming6createEP6Script+0x2c>)
  2fb68a:	2014      	movs	r0, #20
  2fb68c:	2301      	movs	r3, #1
  2fb68e:	f785 ff47 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb692:	1c29      	adds	r1, r5, #0
  2fb694:	1c04      	adds	r4, r0, #0
  2fb696:	f7ef fc51 	bl	2eaf3c <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script>
  2fb69a:	1c20      	adds	r0, r4, #0
  2fb69c:	bd70      	pop	{r4, r5, r6, pc}
  2fb69e:	46c0      	nop			(mov r8, r8)
  2fb6a0:	00378500 	.word	0x00378500
  2fb6a4:	fff48c28 	.word	0xfff48c28
  2fb6a8:	000013ec 	.word	0x000013ec
