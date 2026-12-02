/* _ZN14ScriptCommands18VehicleChasePlayerC2EP6Script
 * ScriptCommands::VehicleChasePlayer::VehicleChasePlayer(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66405
 * Address: 0x002e9905  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66405
 * Status: analysis listing
 */

002e9904 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script>:
  2e9904:	2200      	movs	r2, #0
  2e9906:	4b06      	ldr	r3, [pc, #24]	(2e9920 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script+0x1c>)
  2e9908:	6142      	str	r2, [r0, #20]
  2e990a:	61c2      	str	r2, [r0, #28]
  2e990c:	4a05      	ldr	r2, [pc, #20]	(2e9924 <_ZN14ScriptCommands18VehicleChasePlayerC2EP6Script+0x20>)
  2e990e:	447b      	add	r3, pc
  2e9910:	6041      	str	r1, [r0, #4]
  2e9912:	589a      	ldr	r2, [r3, r2]
  2e9914:	1c13      	adds	r3, r2, #0
  2e9916:	3308      	adds	r3, #8
  2e9918:	323c      	adds	r2, #60
  2e991a:	6003      	str	r3, [r0, #0]
  2e991c:	6082      	str	r2, [r0, #8]
  2e991e:	4770      	bx	lr
  2e9920:	0038a276 	.word	0x0038a276
  2e9924:	0000350c 	.word	0x0000350c
