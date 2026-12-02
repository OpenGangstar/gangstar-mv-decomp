/* _ZN14ScriptCommands14VehicleDriveToC2EP6Script
 * ScriptCommands::VehicleDriveTo::VehicleDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61918
 * Address: 0x002e9855  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61918
 * Status: analysis listing
 */

002e9854 <_ZN14ScriptCommands14VehicleDriveToC2EP6Script>:
  2e9854:	2200      	movs	r2, #0
  2e9856:	4b06      	ldr	r3, [pc, #24]	(2e9870 <_ZN14ScriptCommands14VehicleDriveToC2EP6Script+0x1c>)
  2e9858:	6142      	str	r2, [r0, #20]
  2e985a:	6202      	str	r2, [r0, #32]
  2e985c:	4a05      	ldr	r2, [pc, #20]	(2e9874 <_ZN14ScriptCommands14VehicleDriveToC2EP6Script+0x20>)
  2e985e:	447b      	add	r3, pc
  2e9860:	6041      	str	r1, [r0, #4]
  2e9862:	589a      	ldr	r2, [r3, r2]
  2e9864:	1c13      	adds	r3, r2, #0
  2e9866:	3308      	adds	r3, #8
  2e9868:	323c      	adds	r2, #60
  2e986a:	6003      	str	r3, [r0, #0]
  2e986c:	6082      	str	r2, [r0, #8]
  2e986e:	4770      	bx	lr
  2e9870:	0038a326 	.word	0x0038a326
  2e9874:	00001a50 	.word	0x00001a50
