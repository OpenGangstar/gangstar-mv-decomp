/* _ZN14ScriptCommands18ActorStopForObjectC2EP6Script
 * ScriptCommands::ActorStopForObject::ActorStopForObject(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59581
 * Address: 0x002e88bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59581
 * Status: analysis listing
 */

002e88bc <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script>:
  2e88bc:	2200      	movs	r2, #0
  2e88be:	4b06      	ldr	r3, [pc, #24]	(2e88d8 <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script+0x1c>)
  2e88c0:	6142      	str	r2, [r0, #20]
  2e88c2:	4a06      	ldr	r2, [pc, #24]	(2e88dc <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script+0x20>)
  2e88c4:	447b      	add	r3, pc
  2e88c6:	6041      	str	r1, [r0, #4]
  2e88c8:	589a      	ldr	r2, [r3, r2]
  2e88ca:	1c13      	adds	r3, r2, #0
  2e88cc:	3308      	adds	r3, #8
  2e88ce:	323c      	adds	r2, #60
  2e88d0:	6003      	str	r3, [r0, #0]
  2e88d2:	6082      	str	r2, [r0, #8]
  2e88d4:	4770      	bx	lr
  2e88d6:	46c0      	nop			(mov r8, r8)
  2e88d8:	0038b2c0 	.word	0x0038b2c0
  2e88dc:	00002e4c 	.word	0x00002e4c
