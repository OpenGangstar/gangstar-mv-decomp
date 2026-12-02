/* _ZN14ScriptCommands17ActorCorrectCrash6createEP6Script
 * ScriptCommands::ActorCorrectCrash::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71725
 * Address: 0x002fb0a9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71725
 * Status: analysis listing
 */

002fb0a8 <_ZN14ScriptCommands17ActorCorrectCrash6createEP6Script>:
  2fb0a8:	b570      	push	{r4, r5, r6, lr}
  2fb0aa:	4b08      	ldr	r3, [pc, #32]	(2fb0cc <_ZN14ScriptCommands17ActorCorrectCrash6createEP6Script+0x24>)
  2fb0ac:	4908      	ldr	r1, [pc, #32]	(2fb0d0 <_ZN14ScriptCommands17ActorCorrectCrash6createEP6Script+0x28>)
  2fb0ae:	22fa      	movs	r2, #250
  2fb0b0:	447b      	add	r3, pc
  2fb0b2:	1c05      	adds	r5, r0, #0
  2fb0b4:	1859      	adds	r1, r3, r1
  2fb0b6:	0092      	lsls	r2, r2, #2
  2fb0b8:	2018      	movs	r0, #24
  2fb0ba:	2301      	movs	r3, #1
  2fb0bc:	f786 fa30 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb0c0:	1c29      	adds	r1, r5, #0
  2fb0c2:	1c04      	adds	r4, r0, #0
  2fb0c4:	f7ed fbe8 	bl	2e8898 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script>
  2fb0c8:	1c20      	adds	r0, r4, #0
  2fb0ca:	bd70      	pop	{r4, r5, r6, pc}
  2fb0cc:	00378ad4 	.word	0x00378ad4
  2fb0d0:	fff48c28 	.word	0xfff48c28
