/* _ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script
 * ScriptCommands::ActorUnequipWeapon::ActorUnequipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55635
 * Address: 0x002e92e9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55635
 * Status: analysis listing
 */

002e92e8 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script>:
  2e92e8:	2200      	movs	r2, #0
  2e92ea:	4b06      	ldr	r3, [pc, #24]	(2e9304 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script+0x1c>)
  2e92ec:	6142      	str	r2, [r0, #20]
  2e92ee:	4a06      	ldr	r2, [pc, #24]	(2e9308 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script+0x20>)
  2e92f0:	447b      	add	r3, pc
  2e92f2:	6041      	str	r1, [r0, #4]
  2e92f4:	589a      	ldr	r2, [r3, r2]
  2e92f6:	1c13      	adds	r3, r2, #0
  2e92f8:	3308      	adds	r3, #8
  2e92fa:	323c      	adds	r2, #60
  2e92fc:	6003      	str	r3, [r0, #0]
  2e92fe:	6082      	str	r2, [r0, #8]
  2e9300:	4770      	bx	lr
  2e9302:	46c0      	nop			(mov r8, r8)
  2e9304:	0038a894 	.word	0x0038a894
  2e9308:	00002c4c 	.word	0x00002c4c
