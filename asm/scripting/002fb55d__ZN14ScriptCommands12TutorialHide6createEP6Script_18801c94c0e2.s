/* _ZN14ScriptCommands12TutorialHide6createEP6Script
 * ScriptCommands::TutorialHide::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52262
 * Address: 0x002fb55d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52262
 * Status: analysis listing
 */

002fb55c <_ZN14ScriptCommands12TutorialHide6createEP6Script>:
  2fb55c:	b570      	push	{r4, r5, r6, lr}
  2fb55e:	4b08      	ldr	r3, [pc, #32]	(2fb580 <_ZN14ScriptCommands12TutorialHide6createEP6Script+0x24>)
  2fb560:	4908      	ldr	r1, [pc, #32]	(2fb584 <_ZN14ScriptCommands12TutorialHide6createEP6Script+0x28>)
  2fb562:	1c05      	adds	r5, r0, #0
  2fb564:	447b      	add	r3, pc
  2fb566:	1859      	adds	r1, r3, r1
  2fb568:	4a07      	ldr	r2, [pc, #28]	(2fb588 <_ZN14ScriptCommands12TutorialHide6createEP6Script+0x2c>)
  2fb56a:	2010      	movs	r0, #16
  2fb56c:	2301      	movs	r3, #1
  2fb56e:	f785 ffd7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb572:	1c29      	adds	r1, r5, #0
  2fb574:	1c04      	adds	r4, r0, #0
  2fb576:	f7ef fdd1 	bl	2eb11c <_ZN14ScriptCommands12TutorialHideC1EP6Script>
  2fb57a:	1c20      	adds	r0, r4, #0
  2fb57c:	bd70      	pop	{r4, r5, r6, pc}
  2fb57e:	46c0      	nop			(mov r8, r8)
  2fb580:	00378620 	.word	0x00378620
  2fb584:	fff48c28 	.word	0xfff48c28
  2fb588:	000014ee 	.word	0x000014ee
