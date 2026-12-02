/* _ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::ActorEquipMeleeWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46834
 * Address: 0x002e92a1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46834
 * Status: analysis listing
 */

002e92a0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script>:
  2e92a0:	2200      	movs	r2, #0
  2e92a2:	4b06      	ldr	r3, [pc, #24]	(2e92bc <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script+0x1c>)
  2e92a4:	6142      	str	r2, [r0, #20]
  2e92a6:	4a06      	ldr	r2, [pc, #24]	(2e92c0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script+0x20>)
  2e92a8:	447b      	add	r3, pc
  2e92aa:	6041      	str	r1, [r0, #4]
  2e92ac:	589a      	ldr	r2, [r3, r2]
  2e92ae:	1c13      	adds	r3, r2, #0
  2e92b0:	3308      	adds	r3, #8
  2e92b2:	323c      	adds	r2, #60
  2e92b4:	6003      	str	r3, [r0, #0]
  2e92b6:	6082      	str	r2, [r0, #8]
  2e92b8:	4770      	bx	lr
  2e92ba:	46c0      	nop			(mov r8, r8)
  2e92bc:	0038a8dc 	.word	0x0038a8dc
  2e92c0:	00002f3c 	.word	0x00002f3c
