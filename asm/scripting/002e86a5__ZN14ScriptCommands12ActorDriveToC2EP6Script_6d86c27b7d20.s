/* _ZN14ScriptCommands12ActorDriveToC2EP6Script
 * ScriptCommands::ActorDriveTo::ActorDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64645
 * Address: 0x002e86a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64645
 * Status: analysis listing
 */

002e86a4 <_ZN14ScriptCommands12ActorDriveToC2EP6Script>:
  2e86a4:	2200      	movs	r2, #0
  2e86a6:	4b06      	ldr	r3, [pc, #24]	(2e86c0 <_ZN14ScriptCommands12ActorDriveToC2EP6Script+0x1c>)
  2e86a8:	6142      	str	r2, [r0, #20]
  2e86aa:	61c2      	str	r2, [r0, #28]
  2e86ac:	4a05      	ldr	r2, [pc, #20]	(2e86c4 <_ZN14ScriptCommands12ActorDriveToC2EP6Script+0x20>)
  2e86ae:	447b      	add	r3, pc
  2e86b0:	6041      	str	r1, [r0, #4]
  2e86b2:	589a      	ldr	r2, [r3, r2]
  2e86b4:	1c13      	adds	r3, r2, #0
  2e86b6:	3308      	adds	r3, #8
  2e86b8:	323c      	adds	r2, #60
  2e86ba:	6003      	str	r3, [r0, #0]
  2e86bc:	6082      	str	r2, [r0, #8]
  2e86be:	4770      	bx	lr
  2e86c0:	0038b4d6 	.word	0x0038b4d6
  2e86c4:	000005e4 	.word	0x000005e4
