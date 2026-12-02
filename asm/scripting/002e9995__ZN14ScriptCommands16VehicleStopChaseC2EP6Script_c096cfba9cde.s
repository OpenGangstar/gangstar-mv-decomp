/* _ZN14ScriptCommands16VehicleStopChaseC2EP6Script
 * ScriptCommands::VehicleStopChase::VehicleStopChase(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61751
 * Address: 0x002e9995  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61751
 * Status: analysis listing
 */

002e9994 <_ZN14ScriptCommands16VehicleStopChaseC2EP6Script>:
  2e9994:	2200      	movs	r2, #0
  2e9996:	4b06      	ldr	r3, [pc, #24]	(2e99b0 <_ZN14ScriptCommands16VehicleStopChaseC2EP6Script+0x1c>)
  2e9998:	6142      	str	r2, [r0, #20]
  2e999a:	4a06      	ldr	r2, [pc, #24]	(2e99b4 <_ZN14ScriptCommands16VehicleStopChaseC2EP6Script+0x20>)
  2e999c:	447b      	add	r3, pc
  2e999e:	6041      	str	r1, [r0, #4]
  2e99a0:	589a      	ldr	r2, [r3, r2]
  2e99a2:	1c13      	adds	r3, r2, #0
  2e99a4:	3308      	adds	r3, #8
  2e99a6:	323c      	adds	r2, #60
  2e99a8:	6003      	str	r3, [r0, #0]
  2e99aa:	6082      	str	r2, [r0, #8]
  2e99ac:	4770      	bx	lr
  2e99ae:	46c0      	nop			(mov r8, r8)
  2e99b0:	0038a1e8 	.word	0x0038a1e8
  2e99b4:	00003094 	.word	0x00003094
