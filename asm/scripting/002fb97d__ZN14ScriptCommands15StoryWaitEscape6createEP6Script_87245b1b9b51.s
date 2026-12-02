/* _ZN14ScriptCommands15StoryWaitEscape6createEP6Script
 * ScriptCommands::StoryWaitEscape::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49752
 * Address: 0x002fb97d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49752
 * Status: analysis listing
 */

002fb97c <_ZN14ScriptCommands15StoryWaitEscape6createEP6Script>:
  2fb97c:	b570      	push	{r4, r5, r6, lr}
  2fb97e:	4b08      	ldr	r3, [pc, #32]	(2fb9a0 <_ZN14ScriptCommands15StoryWaitEscape6createEP6Script+0x24>)
  2fb980:	4908      	ldr	r1, [pc, #32]	(2fb9a4 <_ZN14ScriptCommands15StoryWaitEscape6createEP6Script+0x28>)
  2fb982:	1c05      	adds	r5, r0, #0
  2fb984:	447b      	add	r3, pc
  2fb986:	1859      	adds	r1, r3, r1
  2fb988:	4a07      	ldr	r2, [pc, #28]	(2fb9a8 <_ZN14ScriptCommands15StoryWaitEscape6createEP6Script+0x2c>)
  2fb98a:	2010      	movs	r0, #16
  2fb98c:	2301      	movs	r3, #1
  2fb98e:	f785 fdc7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb992:	1c29      	adds	r1, r5, #0
  2fb994:	1c04      	adds	r4, r0, #0
  2fb996:	f7ef f859 	bl	2eaa4c <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script>
  2fb99a:	1c20      	adds	r0, r4, #0
  2fb99c:	bd70      	pop	{r4, r5, r6, pc}
  2fb99e:	46c0      	nop			(mov r8, r8)
  2fb9a0:	00378200 	.word	0x00378200
  2fb9a4:	fff48c28 	.word	0xfff48c28
  2fb9a8:	000010b4 	.word	0x000010b4
