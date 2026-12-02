/* _ZN14ScriptCommands12TutorialShow6createEP6Script
 * ScriptCommands::TutorialShow::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64845
 * Address: 0x002fb4fd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64845
 * Status: analysis listing
 */

002fb4fc <_ZN14ScriptCommands12TutorialShow6createEP6Script>:
  2fb4fc:	b570      	push	{r4, r5, r6, lr}
  2fb4fe:	4b08      	ldr	r3, [pc, #32]	(2fb520 <_ZN14ScriptCommands12TutorialShow6createEP6Script+0x24>)
  2fb500:	4908      	ldr	r1, [pc, #32]	(2fb524 <_ZN14ScriptCommands12TutorialShow6createEP6Script+0x28>)
  2fb502:	1c05      	adds	r5, r0, #0
  2fb504:	447b      	add	r3, pc
  2fb506:	1859      	adds	r1, r3, r1
  2fb508:	4a07      	ldr	r2, [pc, #28]	(2fb528 <_ZN14ScriptCommands12TutorialShow6createEP6Script+0x2c>)
  2fb50a:	2018      	movs	r0, #24
  2fb50c:	2301      	movs	r3, #1
  2fb50e:	f786 f807 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb512:	1c29      	adds	r1, r5, #0
  2fb514:	1c04      	adds	r4, r0, #0
  2fb516:	f7ef fe4f 	bl	2eb1b8 <_ZN14ScriptCommands12TutorialShowC1EP6Script>
  2fb51a:	1c20      	adds	r0, r4, #0
  2fb51c:	bd70      	pop	{r4, r5, r6, pc}
  2fb51e:	46c0      	nop			(mov r8, r8)
  2fb520:	00378680 	.word	0x00378680
  2fb524:	fff48c28 	.word	0xfff48c28
  2fb528:	0000150f 	.word	0x0000150f
