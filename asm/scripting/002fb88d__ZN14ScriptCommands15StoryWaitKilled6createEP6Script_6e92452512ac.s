/* _ZN14ScriptCommands15StoryWaitKilled6createEP6Script
 * ScriptCommands::StoryWaitKilled::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64867
 * Address: 0x002fb88d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64867
 * Status: analysis listing
 */

002fb88c <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script>:
  2fb88c:	b570      	push	{r4, r5, r6, lr}
  2fb88e:	4b08      	ldr	r3, [pc, #32]	(2fb8b0 <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script+0x24>)
  2fb890:	4908      	ldr	r1, [pc, #32]	(2fb8b4 <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script+0x28>)
  2fb892:	1c05      	adds	r5, r0, #0
  2fb894:	447b      	add	r3, pc
  2fb896:	1859      	adds	r1, r3, r1
  2fb898:	4a07      	ldr	r2, [pc, #28]	(2fb8b8 <_ZN14ScriptCommands15StoryWaitKilled6createEP6Script+0x2c>)
  2fb89a:	2038      	movs	r0, #56
  2fb89c:	2301      	movs	r3, #1
  2fb89e:	f785 fe3f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb8a2:	1c29      	adds	r1, r5, #0
  2fb8a4:	1c04      	adds	r4, r0, #0
  2fb8a6:	f7ef f9ab 	bl	2eac00 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script>
  2fb8aa:	1c20      	adds	r0, r4, #0
  2fb8ac:	bd70      	pop	{r4, r5, r6, pc}
  2fb8ae:	46c0      	nop			(mov r8, r8)
  2fb8b0:	003782f0 	.word	0x003782f0
  2fb8b4:	fff48c28 	.word	0xfff48c28
  2fb8b8:	0000126a 	.word	0x0000126a
