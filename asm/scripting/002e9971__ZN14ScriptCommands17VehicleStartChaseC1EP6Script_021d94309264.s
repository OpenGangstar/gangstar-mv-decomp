/* _ZN14ScriptCommands17VehicleStartChaseC1EP6Script
 * ScriptCommands::VehicleStartChase::VehicleStartChase(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51523
 * Address: 0x002e9971  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51523
 * Status: analysis listing
 */

002e9970 <_ZN14ScriptCommands17VehicleStartChaseC1EP6Script>:
  2e9970:	2200      	movs	r2, #0
  2e9972:	4b06      	ldr	r3, [pc, #24]	(2e998c <_ZN14ScriptCommands17VehicleStartChaseC1EP6Script+0x1c>)
  2e9974:	6142      	str	r2, [r0, #20]
  2e9976:	61c2      	str	r2, [r0, #28]
  2e9978:	4a05      	ldr	r2, [pc, #20]	(2e9990 <_ZN14ScriptCommands17VehicleStartChaseC1EP6Script+0x20>)
  2e997a:	447b      	add	r3, pc
  2e997c:	6041      	str	r1, [r0, #4]
  2e997e:	589a      	ldr	r2, [r3, r2]
  2e9980:	1c13      	adds	r3, r2, #0
  2e9982:	3308      	adds	r3, #8
  2e9984:	323c      	adds	r2, #60
  2e9986:	6003      	str	r3, [r0, #0]
  2e9988:	6082      	str	r2, [r0, #8]
  2e998a:	4770      	bx	lr
  2e998c:	0038a20a 	.word	0x0038a20a
  2e9990:	00000fb4 	.word	0x00000fb4
