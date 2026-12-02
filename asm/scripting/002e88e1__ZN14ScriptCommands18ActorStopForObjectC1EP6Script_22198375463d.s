/* _ZN14ScriptCommands18ActorStopForObjectC1EP6Script
 * ScriptCommands::ActorStopForObject::ActorStopForObject(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61551
 * Address: 0x002e88e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61551
 * Status: analysis listing
 */

002e88e0 <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script>:
  2e88e0:	2200      	movs	r2, #0
  2e88e2:	4b06      	ldr	r3, [pc, #24]	(2e88fc <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script+0x1c>)
  2e88e4:	6142      	str	r2, [r0, #20]
  2e88e6:	4a06      	ldr	r2, [pc, #24]	(2e8900 <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script+0x20>)
  2e88e8:	447b      	add	r3, pc
  2e88ea:	6041      	str	r1, [r0, #4]
  2e88ec:	589a      	ldr	r2, [r3, r2]
  2e88ee:	1c13      	adds	r3, r2, #0
  2e88f0:	3308      	adds	r3, #8
  2e88f2:	323c      	adds	r2, #60
  2e88f4:	6003      	str	r3, [r0, #0]
  2e88f6:	6082      	str	r2, [r0, #8]
  2e88f8:	4770      	bx	lr
  2e88fa:	46c0      	nop			(mov r8, r8)
  2e88fc:	0038b29c 	.word	0x0038b29c
  2e8900:	00002e4c 	.word	0x00002e4c
