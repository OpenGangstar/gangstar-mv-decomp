/* _ZN14ScriptCommands18VehicleChasePlayerC1EP6Script
 * ScriptCommands::VehicleChasePlayer::VehicleChasePlayer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47977
 * Address: 0x002e9929  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47977
 * Status: analysis listing
 */

002e9928 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script>:
  2e9928:	2200      	movs	r2, #0
  2e992a:	4b06      	ldr	r3, [pc, #24]	(2e9944 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script+0x1c>)
  2e992c:	6142      	str	r2, [r0, #20]
  2e992e:	61c2      	str	r2, [r0, #28]
  2e9930:	4a05      	ldr	r2, [pc, #20]	(2e9948 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script+0x20>)
  2e9932:	447b      	add	r3, pc
  2e9934:	6041      	str	r1, [r0, #4]
  2e9936:	589a      	ldr	r2, [r3, r2]
  2e9938:	1c13      	adds	r3, r2, #0
  2e993a:	3308      	adds	r3, #8
  2e993c:	323c      	adds	r2, #60
  2e993e:	6003      	str	r3, [r0, #0]
  2e9940:	6082      	str	r2, [r0, #8]
  2e9942:	4770      	bx	lr
  2e9944:	0038a252 	.word	0x0038a252
  2e9948:	0000350c 	.word	0x0000350c
