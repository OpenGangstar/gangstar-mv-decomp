/* _ZN14ScriptCommands8CineStop6createEP6Script
 * ScriptCommands::CineStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59882
 * Address: 0x002fc299  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59882
 * Status: analysis listing
 */

002fc298 <_ZN14ScriptCommands8CineStop6createEP6Script>:
  2fc298:	b570      	push	{r4, r5, r6, lr}
  2fc29a:	4b08      	ldr	r3, [pc, #32]	(2fc2bc <_ZN14ScriptCommands8CineStop6createEP6Script+0x24>)
  2fc29c:	4908      	ldr	r1, [pc, #32]	(2fc2c0 <_ZN14ScriptCommands8CineStop6createEP6Script+0x28>)
  2fc29e:	1c05      	adds	r5, r0, #0
  2fc2a0:	447b      	add	r3, pc
  2fc2a2:	1859      	adds	r1, r3, r1
  2fc2a4:	4a07      	ldr	r2, [pc, #28]	(2fc2c4 <_ZN14ScriptCommands8CineStop6createEP6Script+0x2c>)
  2fc2a6:	2010      	movs	r0, #16
  2fc2a8:	2301      	movs	r3, #1
  2fc2aa:	f785 f939 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc2ae:	1c29      	adds	r1, r5, #0
  2fc2b0:	1c04      	adds	r4, r0, #0
  2fc2b2:	f7ed fcad 	bl	2e9c10 <_ZN14ScriptCommands8CineStopC1EP6Script>
  2fc2b6:	1c20      	adds	r0, r4, #0
  2fc2b8:	bd70      	pop	{r4, r5, r6, pc}
  2fc2ba:	46c0      	nop			(mov r8, r8)
  2fc2bc:	003778e4 	.word	0x003778e4
  2fc2c0:	fff48c28 	.word	0xfff48c28
  2fc2c4:	00000a92 	.word	0x00000a92
