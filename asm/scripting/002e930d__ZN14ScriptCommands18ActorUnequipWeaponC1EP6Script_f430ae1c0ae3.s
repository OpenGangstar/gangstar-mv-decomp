/* _ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script
 * ScriptCommands::ActorUnequipWeapon::ActorUnequipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51475
 * Address: 0x002e930d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51475
 * Status: analysis listing
 */

002e930c <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script>:
  2e930c:	2200      	movs	r2, #0
  2e930e:	4b06      	ldr	r3, [pc, #24]	(2e9328 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script+0x1c>)
  2e9310:	6142      	str	r2, [r0, #20]
  2e9312:	4a06      	ldr	r2, [pc, #24]	(2e932c <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script+0x20>)
  2e9314:	447b      	add	r3, pc
  2e9316:	6041      	str	r1, [r0, #4]
  2e9318:	589a      	ldr	r2, [r3, r2]
  2e931a:	1c13      	adds	r3, r2, #0
  2e931c:	3308      	adds	r3, #8
  2e931e:	323c      	adds	r2, #60
  2e9320:	6003      	str	r3, [r0, #0]
  2e9322:	6082      	str	r2, [r0, #8]
  2e9324:	4770      	bx	lr
  2e9326:	46c0      	nop			(mov r8, r8)
  2e9328:	0038a870 	.word	0x0038a870
  2e932c:	00002c4c 	.word	0x00002c4c
