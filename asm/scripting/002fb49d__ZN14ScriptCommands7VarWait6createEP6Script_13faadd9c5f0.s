/* _ZN14ScriptCommands7VarWait6createEP6Script
 * ScriptCommands::VarWait::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70455
 * Address: 0x002fb49d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70455
 * Status: analysis listing
 */

002fb49c <_ZN14ScriptCommands7VarWait6createEP6Script>:
  2fb49c:	b570      	push	{r4, r5, r6, lr}
  2fb49e:	4b08      	ldr	r3, [pc, #32]	(2fb4c0 <_ZN14ScriptCommands7VarWait6createEP6Script+0x24>)
  2fb4a0:	4908      	ldr	r1, [pc, #32]	(2fb4c4 <_ZN14ScriptCommands7VarWait6createEP6Script+0x28>)
  2fb4a2:	1c05      	adds	r5, r0, #0
  2fb4a4:	447b      	add	r3, pc
  2fb4a6:	1859      	adds	r1, r3, r1
  2fb4a8:	4a07      	ldr	r2, [pc, #28]	(2fb4c8 <_ZN14ScriptCommands7VarWait6createEP6Script+0x2c>)
  2fb4aa:	2018      	movs	r0, #24
  2fb4ac:	2301      	movs	r3, #1
  2fb4ae:	f786 f837 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb4b2:	1c29      	adds	r1, r5, #0
  2fb4b4:	1c04      	adds	r4, r0, #0
  2fb4b6:	f7ef fecf 	bl	2eb258 <_ZN14ScriptCommands7VarWaitC1EP6Script>
  2fb4ba:	1c20      	adds	r0, r4, #0
  2fb4bc:	bd70      	pop	{r4, r5, r6, pc}
  2fb4be:	46c0      	nop			(mov r8, r8)
  2fb4c0:	003786e0 	.word	0x003786e0
  2fb4c4:	fff48c28 	.word	0xfff48c28
  2fb4c8:	00001539 	.word	0x00001539
