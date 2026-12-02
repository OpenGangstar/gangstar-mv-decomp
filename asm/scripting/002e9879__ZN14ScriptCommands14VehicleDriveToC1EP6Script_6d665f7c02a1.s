/* _ZN14ScriptCommands14VehicleDriveToC1EP6Script
 * ScriptCommands::VehicleDriveTo::VehicleDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55276
 * Address: 0x002e9879  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55276
 * Status: analysis listing
 */

002e9878 <_ZN14ScriptCommands14VehicleDriveToC1EP6Script>:
  2e9878:	2200      	movs	r2, #0
  2e987a:	4b06      	ldr	r3, [pc, #24]	(2e9894 <_ZN14ScriptCommands14VehicleDriveToC1EP6Script+0x1c>)
  2e987c:	6142      	str	r2, [r0, #20]
  2e987e:	6202      	str	r2, [r0, #32]
  2e9880:	4a05      	ldr	r2, [pc, #20]	(2e9898 <_ZN14ScriptCommands14VehicleDriveToC1EP6Script+0x20>)
  2e9882:	447b      	add	r3, pc
  2e9884:	6041      	str	r1, [r0, #4]
  2e9886:	589a      	ldr	r2, [r3, r2]
  2e9888:	1c13      	adds	r3, r2, #0
  2e988a:	3308      	adds	r3, #8
  2e988c:	323c      	adds	r2, #60
  2e988e:	6003      	str	r3, [r0, #0]
  2e9890:	6082      	str	r2, [r0, #8]
  2e9892:	4770      	bx	lr
  2e9894:	0038a302 	.word	0x0038a302
  2e9898:	00001a50 	.word	0x00001a50
