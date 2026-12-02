/* _ZN14ScriptCommands10StoryTimer6createEP6Script
 * ScriptCommands::StoryTimer::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51765
 * Address: 0x002fb9ad  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51765
 * Status: analysis listing
 */

002fb9ac <_ZN14ScriptCommands10StoryTimer6createEP6Script>:
  2fb9ac:	b570      	push	{r4, r5, r6, lr}
  2fb9ae:	4b08      	ldr	r3, [pc, #32]	(2fb9d0 <_ZN14ScriptCommands10StoryTimer6createEP6Script+0x24>)
  2fb9b0:	4908      	ldr	r1, [pc, #32]	(2fb9d4 <_ZN14ScriptCommands10StoryTimer6createEP6Script+0x28>)
  2fb9b2:	1c05      	adds	r5, r0, #0
  2fb9b4:	447b      	add	r3, pc
  2fb9b6:	1859      	adds	r1, r3, r1
  2fb9b8:	4a07      	ldr	r2, [pc, #28]	(2fb9d8 <_ZN14ScriptCommands10StoryTimer6createEP6Script+0x2c>)
  2fb9ba:	2018      	movs	r0, #24
  2fb9bc:	2301      	movs	r3, #1
  2fb9be:	f785 fdaf 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb9c2:	1c29      	adds	r1, r5, #0
  2fb9c4:	1c04      	adds	r4, r0, #0
  2fb9c6:	f7ef f81d 	bl	2eaa04 <_ZN14ScriptCommands10StoryTimerC1EP6Script>
  2fb9ca:	1c20      	adds	r0, r4, #0
  2fb9cc:	bd70      	pop	{r4, r5, r6, pc}
  2fb9ce:	46c0      	nop			(mov r8, r8)
  2fb9d0:	003781d0 	.word	0x003781d0
  2fb9d4:	fff48c28 	.word	0xfff48c28
  2fb9d8:	000010a6 	.word	0x000010a6
