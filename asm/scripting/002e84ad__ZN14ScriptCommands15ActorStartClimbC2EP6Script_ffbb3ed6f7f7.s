/* _ZN14ScriptCommands15ActorStartClimbC2EP6Script
 * ScriptCommands::ActorStartClimb::ActorStartClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59704
 * Address: 0x002e84ad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59704
 * Status: analysis listing
 */

002e84ac <_ZN14ScriptCommands15ActorStartClimbC2EP6Script>:
  2e84ac:	2200      	movs	r2, #0
  2e84ae:	4b06      	ldr	r3, [pc, #24]	(2e84c8 <_ZN14ScriptCommands15ActorStartClimbC2EP6Script+0x1c>)
  2e84b0:	6142      	str	r2, [r0, #20]
  2e84b2:	4a06      	ldr	r2, [pc, #24]	(2e84cc <_ZN14ScriptCommands15ActorStartClimbC2EP6Script+0x20>)
  2e84b4:	447b      	add	r3, pc
  2e84b6:	6041      	str	r1, [r0, #4]
  2e84b8:	589a      	ldr	r2, [r3, r2]
  2e84ba:	1c13      	adds	r3, r2, #0
  2e84bc:	3308      	adds	r3, #8
  2e84be:	323c      	adds	r2, #60
  2e84c0:	6003      	str	r3, [r0, #0]
  2e84c2:	6082      	str	r2, [r0, #8]
  2e84c4:	4770      	bx	lr
  2e84c6:	46c0      	nop			(mov r8, r8)
  2e84c8:	0038b6d0 	.word	0x0038b6d0
  2e84cc:	00000c88 	.word	0x00000c88
