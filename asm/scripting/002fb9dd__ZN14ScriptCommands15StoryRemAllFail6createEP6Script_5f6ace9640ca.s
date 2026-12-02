/* _ZN14ScriptCommands15StoryRemAllFail6createEP6Script
 * ScriptCommands::StoryRemAllFail::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65602
 * Address: 0x002fb9dd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65602
 * Status: analysis listing
 */

002fb9dc <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script>:
  2fb9dc:	b570      	push	{r4, r5, r6, lr}
  2fb9de:	4b08      	ldr	r3, [pc, #32]	(2fba00 <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script+0x24>)
  2fb9e0:	4908      	ldr	r1, [pc, #32]	(2fba04 <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script+0x28>)
  2fb9e2:	1c05      	adds	r5, r0, #0
  2fb9e4:	447b      	add	r3, pc
  2fb9e6:	1859      	adds	r1, r3, r1
  2fb9e8:	4a07      	ldr	r2, [pc, #28]	(2fba08 <_ZN14ScriptCommands15StoryRemAllFail6createEP6Script+0x2c>)
  2fb9ea:	2010      	movs	r0, #16
  2fb9ec:	2301      	movs	r3, #1
  2fb9ee:	f785 fd97 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb9f2:	1c29      	adds	r1, r5, #0
  2fb9f4:	1c04      	adds	r4, r0, #0
  2fb9f6:	f7ee ffe1 	bl	2ea9bc <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script>
  2fb9fa:	1c20      	adds	r0, r4, #0
  2fb9fc:	bd70      	pop	{r4, r5, r6, pc}
  2fb9fe:	46c0      	nop			(mov r8, r8)
  2fba00:	003781a0 	.word	0x003781a0
  2fba04:	fff48c28 	.word	0xfff48c28
  2fba08:	00001099 	.word	0x00001099
