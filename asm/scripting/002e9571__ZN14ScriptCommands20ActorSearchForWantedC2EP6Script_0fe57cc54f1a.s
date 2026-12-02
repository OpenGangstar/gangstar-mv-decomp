/* _ZN14ScriptCommands20ActorSearchForWantedC2EP6Script
 * ScriptCommands::ActorSearchForWanted::ActorSearchForWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51121
 * Address: 0x002e9571  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51121
 * Status: analysis listing
 */

002e9570 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script>:
  2e9570:	2200      	movs	r2, #0
  2e9572:	4b06      	ldr	r3, [pc, #24]	(2e958c <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script+0x1c>)
  2e9574:	6142      	str	r2, [r0, #20]
  2e9576:	4a06      	ldr	r2, [pc, #24]	(2e9590 <_ZN14ScriptCommands20ActorSearchForWantedC2EP6Script+0x20>)
  2e9578:	447b      	add	r3, pc
  2e957a:	6041      	str	r1, [r0, #4]
  2e957c:	589a      	ldr	r2, [r3, r2]
  2e957e:	1c13      	adds	r3, r2, #0
  2e9580:	3308      	adds	r3, #8
  2e9582:	323c      	adds	r2, #60
  2e9584:	6003      	str	r3, [r0, #0]
  2e9586:	6082      	str	r2, [r0, #8]
  2e9588:	4770      	bx	lr
  2e958a:	46c0      	nop			(mov r8, r8)
  2e958c:	0038a60c 	.word	0x0038a60c
  2e9590:	00000f0c 	.word	0x00000f0c
