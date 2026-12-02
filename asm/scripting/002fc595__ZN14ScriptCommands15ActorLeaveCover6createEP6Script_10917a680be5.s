/* _ZN14ScriptCommands15ActorLeaveCover6createEP6Script
 * ScriptCommands::ActorLeaveCover::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71614
 * Address: 0x002fc595  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71614
 * Status: analysis listing
 */

002fc594 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script>:
  2fc594:	b570      	push	{r4, r5, r6, lr}
  2fc596:	4b08      	ldr	r3, [pc, #32]	(2fc5b8 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x24>)
  2fc598:	4908      	ldr	r1, [pc, #32]	(2fc5bc <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x28>)
  2fc59a:	1c05      	adds	r5, r0, #0
  2fc59c:	447b      	add	r3, pc
  2fc59e:	1859      	adds	r1, r3, r1
  2fc5a0:	4a07      	ldr	r2, [pc, #28]	(2fc5c0 <_ZN14ScriptCommands15ActorLeaveCover6createEP6Script+0x2c>)
  2fc5a2:	2018      	movs	r0, #24
  2fc5a4:	2301      	movs	r3, #1
  2fc5a6:	f784 ffbb 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc5aa:	1c29      	adds	r1, r5, #0
  2fc5ac:	1c04      	adds	r4, r0, #0
  2fc5ae:	f7ed f8d3 	bl	2e9758 <_ZN14ScriptCommands15ActorLeaveCoverC1EP6Script>
  2fc5b2:	1c20      	adds	r0, r4, #0
  2fc5b4:	bd70      	pop	{r4, r5, r6, pc}
  2fc5b6:	46c0      	nop			(mov r8, r8)
  2fc5b8:	003775e8 	.word	0x003775e8
  2fc5bc:	fff48c28 	.word	0xfff48c28
  2fc5c0:	000008d9 	.word	0x000008d9
