/* _ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script
 * ScriptCommands::ActorUpdateHurdle::ActorUpdateHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65985
 * Address: 0x002e8465  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65985
 * Status: analysis listing
 */

002e8464 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script>:
  2e8464:	2200      	movs	r2, #0
  2e8466:	4b06      	ldr	r3, [pc, #24]	(2e8480 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script+0x1c>)
  2e8468:	6142      	str	r2, [r0, #20]
  2e846a:	4a06      	ldr	r2, [pc, #24]	(2e8484 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script+0x20>)
  2e846c:	447b      	add	r3, pc
  2e846e:	6041      	str	r1, [r0, #4]
  2e8470:	589a      	ldr	r2, [r3, r2]
  2e8472:	1c13      	adds	r3, r2, #0
  2e8474:	3308      	adds	r3, #8
  2e8476:	323c      	adds	r2, #60
  2e8478:	6003      	str	r3, [r0, #0]
  2e847a:	6082      	str	r2, [r0, #8]
  2e847c:	4770      	bx	lr
  2e847e:	46c0      	nop			(mov r8, r8)
  2e8480:	0038b718 	.word	0x0038b718
  2e8484:	00001cb4 	.word	0x00001cb4
