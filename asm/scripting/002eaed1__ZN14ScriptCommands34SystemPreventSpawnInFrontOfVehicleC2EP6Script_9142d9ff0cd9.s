/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::SystemPreventSpawnInFrontOfVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52589
 * Address: 0x002eaed1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52589
 * Status: analysis listing
 */

002eaed0 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script>:
  2eaed0:	2200      	movs	r2, #0
  2eaed2:	4b06      	ldr	r3, [pc, #24]	(2eaeec <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script+0x1c>)
  2eaed4:	6182      	str	r2, [r0, #24]
  2eaed6:	4a06      	ldr	r2, [pc, #24]	(2eaef0 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script+0x20>)
  2eaed8:	447b      	add	r3, pc
  2eaeda:	6041      	str	r1, [r0, #4]
  2eaedc:	589a      	ldr	r2, [r3, r2]
  2eaede:	1c13      	adds	r3, r2, #0
  2eaee0:	3308      	adds	r3, #8
  2eaee2:	323c      	adds	r2, #60
  2eaee4:	6003      	str	r3, [r0, #0]
  2eaee6:	6082      	str	r2, [r0, #8]
  2eaee8:	4770      	bx	lr
  2eaeea:	46c0      	nop			(mov r8, r8)
  2eaeec:	00388cac 	.word	0x00388cac
  2eaef0:	00000598 	.word	0x00000598
