/* _ZN14ScriptCommands14ActorTakeCover6createEP6Script
 * ScriptCommands::ActorTakeCover::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63221
 * Address: 0x002fc5c5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63221
 * Status: analysis listing
 */

002fc5c4 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script>:
  2fc5c4:	b570      	push	{r4, r5, r6, lr}
  2fc5c6:	4b08      	ldr	r3, [pc, #32]	(2fc5e8 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x24>)
  2fc5c8:	4908      	ldr	r1, [pc, #32]	(2fc5ec <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x28>)
  2fc5ca:	1c05      	adds	r5, r0, #0
  2fc5cc:	447b      	add	r3, pc
  2fc5ce:	1859      	adds	r1, r3, r1
  2fc5d0:	4a07      	ldr	r2, [pc, #28]	(2fc5f0 <_ZN14ScriptCommands14ActorTakeCover6createEP6Script+0x2c>)
  2fc5d2:	2018      	movs	r0, #24
  2fc5d4:	2301      	movs	r3, #1
  2fc5d6:	f784 ffa3 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc5da:	1c29      	adds	r1, r5, #0
  2fc5dc:	1c04      	adds	r4, r0, #0
  2fc5de:	f7ed f897 	bl	2e9710 <_ZN14ScriptCommands14ActorTakeCoverC1EP6Script>
  2fc5e2:	1c20      	adds	r0, r4, #0
  2fc5e4:	bd70      	pop	{r4, r5, r6, pc}
  2fc5e6:	46c0      	nop			(mov r8, r8)
  2fc5e8:	003775b8 	.word	0x003775b8
  2fc5ec:	fff48c28 	.word	0xfff48c28
  2fc5f0:	000008ca 	.word	0x000008ca
