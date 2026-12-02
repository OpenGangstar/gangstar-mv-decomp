/* _ZN14ScriptCommands17VehicleStartChaseC2EP6Script
 * ScriptCommands::VehicleStartChase::VehicleStartChase(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65639
 * Address: 0x002e994d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65639
 * Status: analysis listing
 */

002e994c <_ZN14ScriptCommands17VehicleStartChaseC2EP6Script>:
  2e994c:	2200      	movs	r2, #0
  2e994e:	4b06      	ldr	r3, [pc, #24]	(2e9968 <_ZN14ScriptCommands17VehicleStartChaseC2EP6Script+0x1c>)
  2e9950:	6142      	str	r2, [r0, #20]
  2e9952:	61c2      	str	r2, [r0, #28]
  2e9954:	4a05      	ldr	r2, [pc, #20]	(2e996c <_ZN14ScriptCommands17VehicleStartChaseC2EP6Script+0x20>)
  2e9956:	447b      	add	r3, pc
  2e9958:	6041      	str	r1, [r0, #4]
  2e995a:	589a      	ldr	r2, [r3, r2]
  2e995c:	1c13      	adds	r3, r2, #0
  2e995e:	3308      	adds	r3, #8
  2e9960:	323c      	adds	r2, #60
  2e9962:	6003      	str	r3, [r0, #0]
  2e9964:	6082      	str	r2, [r0, #8]
  2e9966:	4770      	bx	lr
  2e9968:	0038a22e 	.word	0x0038a22e
  2e996c:	00000fb4 	.word	0x00000fb4
