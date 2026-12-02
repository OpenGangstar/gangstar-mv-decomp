/* _ZN14ScriptCommands14ActorExitClimb6createEP6Script
 * ScriptCommands::ActorExitClimb::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58308
 * Address: 0x002fb2d5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58308
 * Status: analysis listing
 */

002fb2d4 <_ZN14ScriptCommands14ActorExitClimb6createEP6Script>:
  2fb2d4:	b570      	push	{r4, r5, r6, lr}
  2fb2d6:	4b08      	ldr	r3, [pc, #32]	(2fb2f8 <_ZN14ScriptCommands14ActorExitClimb6createEP6Script+0x24>)
  2fb2d8:	4908      	ldr	r1, [pc, #32]	(2fb2fc <_ZN14ScriptCommands14ActorExitClimb6createEP6Script+0x28>)
  2fb2da:	22f6      	movs	r2, #246
  2fb2dc:	447b      	add	r3, pc
  2fb2de:	1c05      	adds	r5, r0, #0
  2fb2e0:	1859      	adds	r1, r3, r1
  2fb2e2:	0052      	lsls	r2, r2, #1
  2fb2e4:	2018      	movs	r0, #24
  2fb2e6:	2301      	movs	r3, #1
  2fb2e8:	f786 f91a 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb2ec:	1c29      	adds	r1, r5, #0
  2fb2ee:	1c04      	adds	r4, r0, #0
  2fb2f0:	f7ed f912 	bl	2e8518 <_ZN14ScriptCommands14ActorExitClimbC1EP6Script>
  2fb2f4:	1c20      	adds	r0, r4, #0
  2fb2f6:	bd70      	pop	{r4, r5, r6, pc}
  2fb2f8:	003788a8 	.word	0x003788a8
  2fb2fc:	fff48c28 	.word	0xfff48c28
