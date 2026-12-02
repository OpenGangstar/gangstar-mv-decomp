/* _ZN14ScriptCommands15StoryWaitBeaten6createEP6Script
 * ScriptCommands::StoryWaitBeaten::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50078
 * Address: 0x002fb91d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50078
 * Status: analysis listing
 */

002fb91c <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script>:
  2fb91c:	b570      	push	{r4, r5, r6, lr}
  2fb91e:	4b08      	ldr	r3, [pc, #32]	(2fb940 <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script+0x24>)
  2fb920:	4908      	ldr	r1, [pc, #32]	(2fb944 <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script+0x28>)
  2fb922:	1c05      	adds	r5, r0, #0
  2fb924:	447b      	add	r3, pc
  2fb926:	1859      	adds	r1, r3, r1
  2fb928:	4a07      	ldr	r2, [pc, #28]	(2fb948 <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script+0x2c>)
  2fb92a:	2038      	movs	r0, #56
  2fb92c:	2301      	movs	r3, #1
  2fb92e:	f785 fdf7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb932:	1c29      	adds	r1, r5, #0
  2fb934:	1c04      	adds	r4, r0, #0
  2fb936:	f7ef f8ed 	bl	2eab14 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script>
  2fb93a:	1c20      	adds	r0, r4, #0
  2fb93c:	bd70      	pop	{r4, r5, r6, pc}
  2fb93e:	46c0      	nop			(mov r8, r8)
  2fb940:	00378260 	.word	0x00378260
  2fb944:	fff48c28 	.word	0xfff48c28
  2fb948:	00001143 	.word	0x00001143
