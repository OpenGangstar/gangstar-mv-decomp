/* _ZN14ScriptCommands15ActorStartClimbC1EP6Script
 * ScriptCommands::ActorStartClimb::ActorStartClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68485
 * Address: 0x002e84d1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68485
 * Status: analysis listing
 */

002e84d0 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script>:
  2e84d0:	2200      	movs	r2, #0
  2e84d2:	4b06      	ldr	r3, [pc, #24]	(2e84ec <_ZN14ScriptCommands15ActorStartClimbC1EP6Script+0x1c>)
  2e84d4:	6142      	str	r2, [r0, #20]
  2e84d6:	4a06      	ldr	r2, [pc, #24]	(2e84f0 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script+0x20>)
  2e84d8:	447b      	add	r3, pc
  2e84da:	6041      	str	r1, [r0, #4]
  2e84dc:	589a      	ldr	r2, [r3, r2]
  2e84de:	1c13      	adds	r3, r2, #0
  2e84e0:	3308      	adds	r3, #8
  2e84e2:	323c      	adds	r2, #60
  2e84e4:	6003      	str	r3, [r0, #0]
  2e84e6:	6082      	str	r2, [r0, #8]
  2e84e8:	4770      	bx	lr
  2e84ea:	46c0      	nop			(mov r8, r8)
  2e84ec:	0038b6ac 	.word	0x0038b6ac
  2e84f0:	00000c88 	.word	0x00000c88
