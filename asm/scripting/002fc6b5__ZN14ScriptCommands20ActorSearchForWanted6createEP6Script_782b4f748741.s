/* _ZN14ScriptCommands20ActorSearchForWanted6createEP6Script
 * ScriptCommands::ActorSearchForWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69498
 * Address: 0x002fc6b5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69498
 * Status: analysis listing
 */

002fc6b4 <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script>:
  2fc6b4:	b570      	push	{r4, r5, r6, lr}
  2fc6b6:	4b08      	ldr	r3, [pc, #32]	(2fc6d8 <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script+0x24>)
  2fc6b8:	4908      	ldr	r1, [pc, #32]	(2fc6dc <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script+0x28>)
  2fc6ba:	1c05      	adds	r5, r0, #0
  2fc6bc:	447b      	add	r3, pc
  2fc6be:	1859      	adds	r1, r3, r1
  2fc6c0:	4a07      	ldr	r2, [pc, #28]	(2fc6e0 <_ZN14ScriptCommands20ActorSearchForWanted6createEP6Script+0x2c>)
  2fc6c2:	2018      	movs	r0, #24
  2fc6c4:	2301      	movs	r3, #1
  2fc6c6:	f784 ff2b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc6ca:	1c29      	adds	r1, r5, #0
  2fc6cc:	1c04      	adds	r4, r0, #0
  2fc6ce:	f7ec ff61 	bl	2e9594 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script>
  2fc6d2:	1c20      	adds	r0, r4, #0
  2fc6d4:	bd70      	pop	{r4, r5, r6, pc}
  2fc6d6:	46c0      	nop			(mov r8, r8)
  2fc6d8:	003774c8 	.word	0x003774c8
  2fc6dc:	fff48c28 	.word	0xfff48c28
  2fc6e0:	00000849 	.word	0x00000849
