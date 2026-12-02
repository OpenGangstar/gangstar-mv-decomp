/* _ZN14ScriptCommands9CineStart6createEP6Script
 * ScriptCommands::CineStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72467
 * Address: 0x002fc2c9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72467
 * Status: analysis listing
 */

002fc2c8 <_ZN14ScriptCommands9CineStart6createEP6Script>:
  2fc2c8:	b570      	push	{r4, r5, r6, lr}
  2fc2ca:	4b08      	ldr	r3, [pc, #32]	(2fc2ec <_ZN14ScriptCommands9CineStart6createEP6Script+0x24>)
  2fc2cc:	4908      	ldr	r1, [pc, #32]	(2fc2f0 <_ZN14ScriptCommands9CineStart6createEP6Script+0x28>)
  2fc2ce:	22a6      	movs	r2, #166
  2fc2d0:	447b      	add	r3, pc
  2fc2d2:	1c05      	adds	r5, r0, #0
  2fc2d4:	1859      	adds	r1, r3, r1
  2fc2d6:	0112      	lsls	r2, r2, #4
  2fc2d8:	2014      	movs	r0, #20
  2fc2da:	2301      	movs	r3, #1
  2fc2dc:	f785 f920 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc2e0:	1c29      	adds	r1, r5, #0
  2fc2e2:	1c04      	adds	r4, r0, #0
  2fc2e4:	f7ed fc64 	bl	2e9bb0 <_ZN14ScriptCommands9CineStartC1EP6Script>
  2fc2e8:	1c20      	adds	r0, r4, #0
  2fc2ea:	bd70      	pop	{r4, r5, r6, pc}
  2fc2ec:	003778b4 	.word	0x003778b4
  2fc2f0:	fff48c28 	.word	0xfff48c28
