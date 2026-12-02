/* _ZN14ScriptCommands13RaceWaitEnded6createEP6Script
 * ScriptCommands::RaceWaitEnded::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55451
 * Address: 0x002fb5bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55451
 * Status: analysis listing
 */

002fb5bc <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script>:
  2fb5bc:	b570      	push	{r4, r5, r6, lr}
  2fb5be:	4b08      	ldr	r3, [pc, #32]	(2fb5e0 <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script+0x24>)
  2fb5c0:	4908      	ldr	r1, [pc, #32]	(2fb5e4 <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script+0x28>)
  2fb5c2:	1c05      	adds	r5, r0, #0
  2fb5c4:	447b      	add	r3, pc
  2fb5c6:	1859      	adds	r1, r3, r1
  2fb5c8:	4a07      	ldr	r2, [pc, #28]	(2fb5e8 <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script+0x2c>)
  2fb5ca:	2010      	movs	r0, #16
  2fb5cc:	2301      	movs	r3, #1
  2fb5ce:	f785 ffa7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb5d2:	1c29      	adds	r1, r5, #0
  2fb5d4:	1c04      	adds	r4, r0, #0
  2fb5d6:	f7ef fd57 	bl	2eb088 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script>
  2fb5da:	1c20      	adds	r0, r4, #0
  2fb5dc:	bd70      	pop	{r4, r5, r6, pc}
  2fb5de:	46c0      	nop			(mov r8, r8)
  2fb5e0:	003785c0 	.word	0x003785c0
  2fb5e4:	fff48c28 	.word	0xfff48c28
  2fb5e8:	000014a4 	.word	0x000014a4
