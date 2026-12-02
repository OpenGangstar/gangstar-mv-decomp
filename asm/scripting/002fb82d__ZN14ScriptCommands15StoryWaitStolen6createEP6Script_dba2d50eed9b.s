/* _ZN14ScriptCommands15StoryWaitStolen6createEP6Script
 * ScriptCommands::StoryWaitStolen::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56408
 * Address: 0x002fb82d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56408
 * Status: analysis listing
 */

002fb82c <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script>:
  2fb82c:	b570      	push	{r4, r5, r6, lr}
  2fb82e:	4b08      	ldr	r3, [pc, #32]	(2fb850 <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script+0x24>)
  2fb830:	4908      	ldr	r1, [pc, #32]	(2fb854 <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script+0x28>)
  2fb832:	1c05      	adds	r5, r0, #0
  2fb834:	447b      	add	r3, pc
  2fb836:	1859      	adds	r1, r3, r1
  2fb838:	4a07      	ldr	r2, [pc, #28]	(2fb858 <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script+0x2c>)
  2fb83a:	2018      	movs	r0, #24
  2fb83c:	2301      	movs	r3, #1
  2fb83e:	f785 fe6f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb842:	1c29      	adds	r1, r5, #0
  2fb844:	1c04      	adds	r4, r0, #0
  2fb846:	f7ef fa27 	bl	2eac98 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script>
  2fb84a:	1c20      	adds	r0, r4, #0
  2fb84c:	bd70      	pop	{r4, r5, r6, pc}
  2fb84e:	46c0      	nop			(mov r8, r8)
  2fb850:	00378350 	.word	0x00378350
  2fb854:	fff48c28 	.word	0xfff48c28
  2fb858:	0000130f 	.word	0x0000130f
