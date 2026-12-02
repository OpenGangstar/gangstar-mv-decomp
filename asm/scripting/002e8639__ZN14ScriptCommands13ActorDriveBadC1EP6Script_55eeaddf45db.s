/* _ZN14ScriptCommands13ActorDriveBadC1EP6Script
 * ScriptCommands::ActorDriveBad::ActorDriveBad(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49741
 * Address: 0x002e8639  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49741
 * Status: analysis listing
 */

002e8638 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script>:
  2e8638:	2200      	movs	r2, #0
  2e863a:	4b06      	ldr	r3, [pc, #24]	(2e8654 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script+0x1c>)
  2e863c:	60c2      	str	r2, [r0, #12]
  2e863e:	4a06      	ldr	r2, [pc, #24]	(2e8658 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script+0x20>)
  2e8640:	447b      	add	r3, pc
  2e8642:	6041      	str	r1, [r0, #4]
  2e8644:	589a      	ldr	r2, [r3, r2]
  2e8646:	1c13      	adds	r3, r2, #0
  2e8648:	3308      	adds	r3, #8
  2e864a:	3234      	adds	r2, #52
  2e864c:	6003      	str	r3, [r0, #0]
  2e864e:	6082      	str	r2, [r0, #8]
  2e8650:	4770      	bx	lr
  2e8652:	46c0      	nop			(mov r8, r8)
  2e8654:	0038b544 	.word	0x0038b544
  2e8658:	00000e1c 	.word	0x00000e1c
