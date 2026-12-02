/* _ZN14ScriptCommands20ActorSearchForWantedC1EP6Script
 * ScriptCommands::ActorSearchForWanted::ActorSearchForWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49587
 * Address: 0x002e9595  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49587
 * Status: analysis listing
 */

002e9594 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script>:
  2e9594:	2200      	movs	r2, #0
  2e9596:	4b06      	ldr	r3, [pc, #24]	(2e95b0 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script+0x1c>)
  2e9598:	6142      	str	r2, [r0, #20]
  2e959a:	4a06      	ldr	r2, [pc, #24]	(2e95b4 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script+0x20>)
  2e959c:	447b      	add	r3, pc
  2e959e:	6041      	str	r1, [r0, #4]
  2e95a0:	589a      	ldr	r2, [r3, r2]
  2e95a2:	1c13      	adds	r3, r2, #0
  2e95a4:	3308      	adds	r3, #8
  2e95a6:	323c      	adds	r2, #60
  2e95a8:	6003      	str	r3, [r0, #0]
  2e95aa:	6082      	str	r2, [r0, #8]
  2e95ac:	4770      	bx	lr
  2e95ae:	46c0      	nop			(mov r8, r8)
  2e95b0:	0038a5e8 	.word	0x0038a5e8
  2e95b4:	00000f0c 	.word	0x00000f0c
