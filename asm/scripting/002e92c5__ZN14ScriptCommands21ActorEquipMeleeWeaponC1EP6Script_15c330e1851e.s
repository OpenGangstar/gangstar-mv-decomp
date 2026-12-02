/* _ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::ActorEquipMeleeWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50495
 * Address: 0x002e92c5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50495
 * Status: analysis listing
 */

002e92c4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script>:
  2e92c4:	2200      	movs	r2, #0
  2e92c6:	4b06      	ldr	r3, [pc, #24]	(2e92e0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script+0x1c>)
  2e92c8:	6142      	str	r2, [r0, #20]
  2e92ca:	4a06      	ldr	r2, [pc, #24]	(2e92e4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script+0x20>)
  2e92cc:	447b      	add	r3, pc
  2e92ce:	6041      	str	r1, [r0, #4]
  2e92d0:	589a      	ldr	r2, [r3, r2]
  2e92d2:	1c13      	adds	r3, r2, #0
  2e92d4:	3308      	adds	r3, #8
  2e92d6:	323c      	adds	r2, #60
  2e92d8:	6003      	str	r3, [r0, #0]
  2e92da:	6082      	str	r2, [r0, #8]
  2e92dc:	4770      	bx	lr
  2e92de:	46c0      	nop			(mov r8, r8)
  2e92e0:	0038a8b8 	.word	0x0038a8b8
  2e92e4:	00002f3c 	.word	0x00002f3c
