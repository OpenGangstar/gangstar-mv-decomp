/* _ZN14ScriptCommands12ActorDriveTo6createEP6Script
 * ScriptCommands::ActorDriveTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68404
 * Address: 0x002fb1b9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68404
 * Status: analysis listing
 */

002fb1b8 <_ZN14ScriptCommands12ActorDriveTo6createEP6Script>:
  2fb1b8:	b570      	push	{r4, r5, r6, lr}
  2fb1ba:	4b08      	ldr	r3, [pc, #32]	(2fb1dc <_ZN14ScriptCommands12ActorDriveTo6createEP6Script+0x24>)
  2fb1bc:	4908      	ldr	r1, [pc, #32]	(2fb1e0 <_ZN14ScriptCommands12ActorDriveTo6createEP6Script+0x28>)
  2fb1be:	1c05      	adds	r5, r0, #0
  2fb1c0:	447b      	add	r3, pc
  2fb1c2:	1859      	adds	r1, r3, r1
  2fb1c4:	4a07      	ldr	r2, [pc, #28]	(2fb1e4 <_ZN14ScriptCommands12ActorDriveTo6createEP6Script+0x2c>)
  2fb1c6:	2020      	movs	r0, #32
  2fb1c8:	2301      	movs	r3, #1
  2fb1ca:	f786 f9a9 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb1ce:	1c29      	adds	r1, r5, #0
  2fb1d0:	1c04      	adds	r4, r0, #0
  2fb1d2:	f7ed fa79 	bl	2e86c8 <_ZN14ScriptCommands12ActorDriveToC1EP6Script>
  2fb1d6:	1c20      	adds	r0, r4, #0
  2fb1d8:	bd70      	pop	{r4, r5, r6, pc}
  2fb1da:	46c0      	nop			(mov r8, r8)
  2fb1dc:	003789c4 	.word	0x003789c4
  2fb1e0:	fff48c28 	.word	0xfff48c28
  2fb1e4:	00000366 	.word	0x00000366
