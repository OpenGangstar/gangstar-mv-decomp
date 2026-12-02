/* _ZN14ScriptCommands13ActorDriveBadC2EP6Script
 * ScriptCommands::ActorDriveBad::ActorDriveBad(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70580
 * Address: 0x002e8615  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70580
 * Status: analysis listing
 */

002e8614 <_ZN14ScriptCommands13ActorDriveBadC2EP6Script>:
  2e8614:	2200      	movs	r2, #0
  2e8616:	4b06      	ldr	r3, [pc, #24]	(2e8630 <_ZN14ScriptCommands13ActorDriveBadC2EP6Script+0x1c>)
  2e8618:	60c2      	str	r2, [r0, #12]
  2e861a:	4a06      	ldr	r2, [pc, #24]	(2e8634 <_ZN14ScriptCommands13ActorDriveBadC2EP6Script+0x20>)
  2e861c:	447b      	add	r3, pc
  2e861e:	6041      	str	r1, [r0, #4]
  2e8620:	589a      	ldr	r2, [r3, r2]
  2e8622:	1c13      	adds	r3, r2, #0
  2e8624:	3308      	adds	r3, #8
  2e8626:	3234      	adds	r2, #52
  2e8628:	6003      	str	r3, [r0, #0]
  2e862a:	6082      	str	r2, [r0, #8]
  2e862c:	4770      	bx	lr
  2e862e:	46c0      	nop			(mov r8, r8)
  2e8630:	0038b568 	.word	0x0038b568
  2e8634:	00000e1c 	.word	0x00000e1c
