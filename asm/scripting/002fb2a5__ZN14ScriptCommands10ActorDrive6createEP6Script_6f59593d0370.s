/* _ZN14ScriptCommands10ActorDrive6createEP6Script
 * ScriptCommands::ActorDrive::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72452
 * Address: 0x002fb2a5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72452
 * Status: analysis listing
 */

002fb2a4 <_ZN14ScriptCommands10ActorDrive6createEP6Script>:
  2fb2a4:	b570      	push	{r4, r5, r6, lr}
  2fb2a6:	4b08      	ldr	r3, [pc, #32]	(2fb2c8 <_ZN14ScriptCommands10ActorDrive6createEP6Script+0x24>)
  2fb2a8:	4908      	ldr	r1, [pc, #32]	(2fb2cc <_ZN14ScriptCommands10ActorDrive6createEP6Script+0x28>)
  2fb2aa:	1c05      	adds	r5, r0, #0
  2fb2ac:	447b      	add	r3, pc
  2fb2ae:	1859      	adds	r1, r3, r1
  2fb2b0:	4a07      	ldr	r2, [pc, #28]	(2fb2d0 <_ZN14ScriptCommands10ActorDrive6createEP6Script+0x2c>)
  2fb2b2:	2018      	movs	r0, #24
  2fb2b4:	2301      	movs	r3, #1
  2fb2b6:	f786 f933 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb2ba:	1c29      	adds	r1, r5, #0
  2fb2bc:	1c04      	adds	r4, r0, #0
  2fb2be:	f7ed f94f 	bl	2e8560 <_ZN14ScriptCommands10ActorDriveC1EP6Script>
  2fb2c2:	1c20      	adds	r0, r4, #0
  2fb2c4:	bd70      	pop	{r4, r5, r6, pc}
  2fb2c6:	46c0      	nop			(mov r8, r8)
  2fb2c8:	003788d8 	.word	0x003788d8
  2fb2cc:	fff48c28 	.word	0xfff48c28
  2fb2d0:	00000207 	.word	0x00000207
