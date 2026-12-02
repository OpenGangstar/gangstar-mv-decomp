/* _ZN14ScriptCommands9ActorGoToC2EP6Script
 * ScriptCommands::ActorGoTo::ActorGoTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48785
 * Address: 0x002e83d5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48785
 * Status: analysis listing
 */

002e83d4 <_ZN14ScriptCommands9ActorGoToC2EP6Script>:
  2e83d4:	2200      	movs	r2, #0
  2e83d6:	4b06      	ldr	r3, [pc, #24]	(2e83f0 <_ZN14ScriptCommands9ActorGoToC2EP6Script+0x1c>)
  2e83d8:	6142      	str	r2, [r0, #20]
  2e83da:	4a06      	ldr	r2, [pc, #24]	(2e83f4 <_ZN14ScriptCommands9ActorGoToC2EP6Script+0x20>)
  2e83dc:	447b      	add	r3, pc
  2e83de:	6041      	str	r1, [r0, #4]
  2e83e0:	589a      	ldr	r2, [r3, r2]
  2e83e2:	1c13      	adds	r3, r2, #0
  2e83e4:	3308      	adds	r3, #8
  2e83e6:	323c      	adds	r2, #60
  2e83e8:	6003      	str	r3, [r0, #0]
  2e83ea:	6082      	str	r2, [r0, #8]
  2e83ec:	4770      	bx	lr
  2e83ee:	46c0      	nop			(mov r8, r8)
  2e83f0:	0038b7a8 	.word	0x0038b7a8
  2e83f4:	000030d4 	.word	0x000030d4
