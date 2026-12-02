/* _ZN14ScriptCommands14ActorSetWeaponC1EP6Script
 * ScriptCommands::ActorSetWeapon::ActorSetWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59606
 * Address: 0x002e8bb1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59606
 * Status: analysis listing
 */

002e8bb0 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script>:
  2e8bb0:	2200      	movs	r2, #0
  2e8bb2:	4b06      	ldr	r3, [pc, #24]	(2e8bcc <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script+0x1c>)
  2e8bb4:	6182      	str	r2, [r0, #24]
  2e8bb6:	4a06      	ldr	r2, [pc, #24]	(2e8bd0 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script+0x20>)
  2e8bb8:	447b      	add	r3, pc
  2e8bba:	6041      	str	r1, [r0, #4]
  2e8bbc:	589a      	ldr	r2, [r3, r2]
  2e8bbe:	1c13      	adds	r3, r2, #0
  2e8bc0:	3308      	adds	r3, #8
  2e8bc2:	323c      	adds	r2, #60
  2e8bc4:	6003      	str	r3, [r0, #0]
  2e8bc6:	6082      	str	r2, [r0, #8]
  2e8bc8:	4770      	bx	lr
  2e8bca:	46c0      	nop			(mov r8, r8)
  2e8bcc:	0038afcc 	.word	0x0038afcc
  2e8bd0:	000020c4 	.word	0x000020c4
