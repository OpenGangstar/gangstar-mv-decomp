/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::SystemPreventSpawnInFrontOfVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68024
 * Address: 0x002eaef5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68024
 * Status: analysis listing
 */

002eaef4 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script>:
  2eaef4:	2200      	movs	r2, #0
  2eaef6:	4b06      	ldr	r3, [pc, #24]	(2eaf10 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script+0x1c>)
  2eaef8:	6182      	str	r2, [r0, #24]
  2eaefa:	4a06      	ldr	r2, [pc, #24]	(2eaf14 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script+0x20>)
  2eaefc:	447b      	add	r3, pc
  2eaefe:	6041      	str	r1, [r0, #4]
  2eaf00:	589a      	ldr	r2, [r3, r2]
  2eaf02:	1c13      	adds	r3, r2, #0
  2eaf04:	3308      	adds	r3, #8
  2eaf06:	323c      	adds	r2, #60
  2eaf08:	6003      	str	r3, [r0, #0]
  2eaf0a:	6082      	str	r2, [r0, #8]
  2eaf0c:	4770      	bx	lr
  2eaf0e:	46c0      	nop			(mov r8, r8)
  2eaf10:	00388c88 	.word	0x00388c88
  2eaf14:	00000598 	.word	0x00000598
