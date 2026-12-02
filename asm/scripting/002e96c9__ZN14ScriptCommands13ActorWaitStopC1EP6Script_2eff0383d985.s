/* _ZN14ScriptCommands13ActorWaitStopC1EP6Script
 * ScriptCommands::ActorWaitStop::ActorWaitStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66130
 * Address: 0x002e96c9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66130
 * Status: analysis listing
 */

002e96c8 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script>:
  2e96c8:	2200      	movs	r2, #0
  2e96ca:	4b06      	ldr	r3, [pc, #24]	(2e96e4 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script+0x1c>)
  2e96cc:	6142      	str	r2, [r0, #20]
  2e96ce:	4a06      	ldr	r2, [pc, #24]	(2e96e8 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script+0x20>)
  2e96d0:	447b      	add	r3, pc
  2e96d2:	6041      	str	r1, [r0, #4]
  2e96d4:	589a      	ldr	r2, [r3, r2]
  2e96d6:	1c13      	adds	r3, r2, #0
  2e96d8:	3308      	adds	r3, #8
  2e96da:	323c      	adds	r2, #60
  2e96dc:	6003      	str	r3, [r0, #0]
  2e96de:	6082      	str	r2, [r0, #8]
  2e96e0:	4770      	bx	lr
  2e96e2:	46c0      	nop			(mov r8, r8)
  2e96e4:	0038a4b4 	.word	0x0038a4b4
  2e96e8:	00002f88 	.word	0x00002f88
