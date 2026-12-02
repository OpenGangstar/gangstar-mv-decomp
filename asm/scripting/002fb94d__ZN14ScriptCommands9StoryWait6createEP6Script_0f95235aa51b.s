/* _ZN14ScriptCommands9StoryWait6createEP6Script
 * ScriptCommands::StoryWait::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64216
 * Address: 0x002fb94d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64216
 * Status: analysis listing
 */

002fb94c <_ZN14ScriptCommands9StoryWait6createEP6Script>:
  2fb94c:	b570      	push	{r4, r5, r6, lr}
  2fb94e:	4b08      	ldr	r3, [pc, #32]	(2fb970 <_ZN14ScriptCommands9StoryWait6createEP6Script+0x24>)
  2fb950:	4908      	ldr	r1, [pc, #32]	(2fb974 <_ZN14ScriptCommands9StoryWait6createEP6Script+0x28>)
  2fb952:	1c05      	adds	r5, r0, #0
  2fb954:	447b      	add	r3, pc
  2fb956:	1859      	adds	r1, r3, r1
  2fb958:	4a07      	ldr	r2, [pc, #28]	(2fb978 <_ZN14ScriptCommands9StoryWait6createEP6Script+0x2c>)
  2fb95a:	2018      	movs	r0, #24
  2fb95c:	2301      	movs	r3, #1
  2fb95e:	f785 fddf 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb962:	1c29      	adds	r1, r5, #0
  2fb964:	1c04      	adds	r4, r0, #0
  2fb966:	f7ef f897 	bl	2eaa98 <_ZN14ScriptCommands9StoryWaitC1EP6Script>
  2fb96a:	1c20      	adds	r0, r4, #0
  2fb96c:	bd70      	pop	{r4, r5, r6, pc}
  2fb96e:	46c0      	nop			(mov r8, r8)
  2fb970:	00378230 	.word	0x00378230
  2fb974:	fff48c28 	.word	0xfff48c28
  2fb978:	00001125 	.word	0x00001125
