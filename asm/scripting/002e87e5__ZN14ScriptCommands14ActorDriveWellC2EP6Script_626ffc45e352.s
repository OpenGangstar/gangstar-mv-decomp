/* _ZN14ScriptCommands14ActorDriveWellC2EP6Script
 * ScriptCommands::ActorDriveWell::ActorDriveWell(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49762
 * Address: 0x002e87e5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49762
 * Status: analysis listing
 */

002e87e4 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script>:
  2e87e4:	2200      	movs	r2, #0
  2e87e6:	4b06      	ldr	r3, [pc, #24]	(2e8800 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script+0x1c>)
  2e87e8:	60c2      	str	r2, [r0, #12]
  2e87ea:	4a06      	ldr	r2, [pc, #24]	(2e8804 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script+0x20>)
  2e87ec:	447b      	add	r3, pc
  2e87ee:	6041      	str	r1, [r0, #4]
  2e87f0:	589a      	ldr	r2, [r3, r2]
  2e87f2:	1c13      	adds	r3, r2, #0
  2e87f4:	3308      	adds	r3, #8
  2e87f6:	3234      	adds	r2, #52
  2e87f8:	6003      	str	r3, [r0, #0]
  2e87fa:	6082      	str	r2, [r0, #8]
  2e87fc:	4770      	bx	lr
  2e87fe:	46c0      	nop			(mov r8, r8)
  2e8800:	0038b398 	.word	0x0038b398
  2e8804:	00002cf4 	.word	0x00002cf4
