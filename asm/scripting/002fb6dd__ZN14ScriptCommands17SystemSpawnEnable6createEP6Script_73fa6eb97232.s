/* _ZN14ScriptCommands17SystemSpawnEnable6createEP6Script
 * ScriptCommands::SystemSpawnEnable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49991
 * Address: 0x002fb6dd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49991
 * Status: analysis listing
 */

002fb6dc <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script>:
  2fb6dc:	b570      	push	{r4, r5, r6, lr}
  2fb6de:	4b08      	ldr	r3, [pc, #32]	(2fb700 <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script+0x24>)
  2fb6e0:	4908      	ldr	r1, [pc, #32]	(2fb704 <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script+0x28>)
  2fb6e2:	1c05      	adds	r5, r0, #0
  2fb6e4:	447b      	add	r3, pc
  2fb6e6:	1859      	adds	r1, r3, r1
  2fb6e8:	4a07      	ldr	r2, [pc, #28]	(2fb708 <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script+0x2c>)
  2fb6ea:	2014      	movs	r0, #20
  2fb6ec:	2301      	movs	r3, #1
  2fb6ee:	f785 ff17 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb6f2:	1c29      	adds	r1, r5, #0
  2fb6f4:	1c04      	adds	r4, r0, #0
  2fb6f6:	f7ef fbd9 	bl	2eaeac <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script>
  2fb6fa:	1c20      	adds	r0, r4, #0
  2fb6fc:	bd70      	pop	{r4, r5, r6, pc}
  2fb6fe:	46c0      	nop			(mov r8, r8)
  2fb700:	003784a0 	.word	0x003784a0
  2fb704:	fff48c28 	.word	0xfff48c28
  2fb708:	000013c6 	.word	0x000013c6
