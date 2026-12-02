/* _ZN14ScriptCommands11SystemDebug6createEP6Script
 * ScriptCommands::SystemDebug::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59993
 * Address: 0x002fb64d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59993
 * Status: analysis listing
 */

002fb64c <_ZN14ScriptCommands11SystemDebug6createEP6Script>:
  2fb64c:	b570      	push	{r4, r5, r6, lr}
  2fb64e:	4b08      	ldr	r3, [pc, #32]	(2fb670 <_ZN14ScriptCommands11SystemDebug6createEP6Script+0x24>)
  2fb650:	4908      	ldr	r1, [pc, #32]	(2fb674 <_ZN14ScriptCommands11SystemDebug6createEP6Script+0x28>)
  2fb652:	1c05      	adds	r5, r0, #0
  2fb654:	447b      	add	r3, pc
  2fb656:	1859      	adds	r1, r3, r1
  2fb658:	4a07      	ldr	r2, [pc, #28]	(2fb678 <_ZN14ScriptCommands11SystemDebug6createEP6Script+0x2c>)
  2fb65a:	2018      	movs	r0, #24
  2fb65c:	2301      	movs	r3, #1
  2fb65e:	f785 ff5f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb662:	1c29      	adds	r1, r5, #0
  2fb664:	1c04      	adds	r4, r0, #0
  2fb666:	f7ef fca1 	bl	2eafac <_ZN14ScriptCommands11SystemDebugC1EP6Script>
  2fb66a:	1c20      	adds	r0, r4, #0
  2fb66c:	bd70      	pop	{r4, r5, r6, pc}
  2fb66e:	46c0      	nop			(mov r8, r8)
  2fb670:	00378530 	.word	0x00378530
  2fb674:	fff48c28 	.word	0xfff48c28
  2fb678:	00001435 	.word	0x00001435
