/* _ZN14ScriptCommands12ActorDriveToC1EP6Script
 * ScriptCommands::ActorDriveTo::ActorDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63465
 * Address: 0x002e86c9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63465
 * Status: analysis listing
 */

002e86c8 <_ZN14ScriptCommands12ActorDriveToC1EP6Script>:
  2e86c8:	2200      	movs	r2, #0
  2e86ca:	4b06      	ldr	r3, [pc, #24]	(2e86e4 <_ZN14ScriptCommands12ActorDriveToC1EP6Script+0x1c>)
  2e86cc:	6142      	str	r2, [r0, #20]
  2e86ce:	61c2      	str	r2, [r0, #28]
  2e86d0:	4a05      	ldr	r2, [pc, #20]	(2e86e8 <_ZN14ScriptCommands12ActorDriveToC1EP6Script+0x20>)
  2e86d2:	447b      	add	r3, pc
  2e86d4:	6041      	str	r1, [r0, #4]
  2e86d6:	589a      	ldr	r2, [r3, r2]
  2e86d8:	1c13      	adds	r3, r2, #0
  2e86da:	3308      	adds	r3, #8
  2e86dc:	323c      	adds	r2, #60
  2e86de:	6003      	str	r3, [r0, #0]
  2e86e0:	6082      	str	r2, [r0, #8]
  2e86e2:	4770      	bx	lr
  2e86e4:	0038b4b2 	.word	0x0038b4b2
  2e86e8:	000005e4 	.word	0x000005e4
