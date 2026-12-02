/* _ZN14ScriptCommands13ActorWaitStopC2EP6Script
 * ScriptCommands::ActorWaitStop::ActorWaitStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50044
 * Address: 0x002e96a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50044
 * Status: analysis listing
 */

002e96a4 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script>:
  2e96a4:	2200      	movs	r2, #0
  2e96a6:	4b06      	ldr	r3, [pc, #24]	(2e96c0 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script+0x1c>)
  2e96a8:	6142      	str	r2, [r0, #20]
  2e96aa:	4a06      	ldr	r2, [pc, #24]	(2e96c4 <_ZN14ScriptCommands13ActorWaitStopC2EP6Script+0x20>)
  2e96ac:	447b      	add	r3, pc
  2e96ae:	6041      	str	r1, [r0, #4]
  2e96b0:	589a      	ldr	r2, [r3, r2]
  2e96b2:	1c13      	adds	r3, r2, #0
  2e96b4:	3308      	adds	r3, #8
  2e96b6:	323c      	adds	r2, #60
  2e96b8:	6003      	str	r3, [r0, #0]
  2e96ba:	6082      	str	r2, [r0, #8]
  2e96bc:	4770      	bx	lr
  2e96be:	46c0      	nop			(mov r8, r8)
  2e96c0:	0038a4d8 	.word	0x0038a4d8
  2e96c4:	00002f88 	.word	0x00002f88
