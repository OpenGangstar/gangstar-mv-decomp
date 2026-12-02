/* _ZN14ScriptCommands11TutorialPop6createEP6Script
 * ScriptCommands::TutorialPop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53137
 * Address: 0x002fb52d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53137
 * Status: analysis listing
 */

002fb52c <_ZN14ScriptCommands11TutorialPop6createEP6Script>:
  2fb52c:	b570      	push	{r4, r5, r6, lr}
  2fb52e:	4b08      	ldr	r3, [pc, #32]	(2fb550 <_ZN14ScriptCommands11TutorialPop6createEP6Script+0x24>)
  2fb530:	4908      	ldr	r1, [pc, #32]	(2fb554 <_ZN14ScriptCommands11TutorialPop6createEP6Script+0x28>)
  2fb532:	1c05      	adds	r5, r0, #0
  2fb534:	447b      	add	r3, pc
  2fb536:	1859      	adds	r1, r3, r1
  2fb538:	4a07      	ldr	r2, [pc, #28]	(2fb558 <_ZN14ScriptCommands11TutorialPop6createEP6Script+0x2c>)
  2fb53a:	2018      	movs	r0, #24
  2fb53c:	2301      	movs	r3, #1
  2fb53e:	f785 ffef 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb542:	1c29      	adds	r1, r5, #0
  2fb544:	1c04      	adds	r4, r0, #0
  2fb546:	f7ef fe0f 	bl	2eb168 <_ZN14ScriptCommands11TutorialPopC1EP6Script>
  2fb54a:	1c20      	adds	r0, r4, #0
  2fb54c:	bd70      	pop	{r4, r5, r6, pc}
  2fb54e:	46c0      	nop			(mov r8, r8)
  2fb550:	00378650 	.word	0x00378650
  2fb554:	fff48c28 	.word	0xfff48c28
  2fb558:	000014fe 	.word	0x000014fe
