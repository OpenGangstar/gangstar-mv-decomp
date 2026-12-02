/* _ZN14ScriptCommands15ActorFollowPathC1EP6Script
 * ScriptCommands::ActorFollowPath::ActorFollowPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52634
 * Address: 0x002e8369  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52634
 * Status: analysis listing
 */

002e8368 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script>:
  2e8368:	2200      	movs	r2, #0
  2e836a:	4b06      	ldr	r3, [pc, #24]	(2e8384 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script+0x1c>)
  2e836c:	6142      	str	r2, [r0, #20]
  2e836e:	4a06      	ldr	r2, [pc, #24]	(2e8388 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script+0x20>)
  2e8370:	447b      	add	r3, pc
  2e8372:	6041      	str	r1, [r0, #4]
  2e8374:	589a      	ldr	r2, [r3, r2]
  2e8376:	1c13      	adds	r3, r2, #0
  2e8378:	3308      	adds	r3, #8
  2e837a:	323c      	adds	r2, #60
  2e837c:	6003      	str	r3, [r0, #0]
  2e837e:	6082      	str	r2, [r0, #8]
  2e8380:	4770      	bx	lr
  2e8382:	46c0      	nop			(mov r8, r8)
  2e8384:	0038b814 	.word	0x0038b814
  2e8388:	00001ba8 	.word	0x00001ba8
