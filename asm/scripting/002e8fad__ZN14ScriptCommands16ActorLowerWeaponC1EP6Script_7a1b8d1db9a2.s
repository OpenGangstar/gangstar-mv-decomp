/* _ZN14ScriptCommands16ActorLowerWeaponC1EP6Script
 * ScriptCommands::ActorLowerWeapon::ActorLowerWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56040
 * Address: 0x002e8fad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56040
 * Status: analysis listing
 */

002e8fac <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script>:
  2e8fac:	2200      	movs	r2, #0
  2e8fae:	4b06      	ldr	r3, [pc, #24]	(2e8fc8 <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script+0x1c>)
  2e8fb0:	6142      	str	r2, [r0, #20]
  2e8fb2:	4a06      	ldr	r2, [pc, #24]	(2e8fcc <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script+0x20>)
  2e8fb4:	447b      	add	r3, pc
  2e8fb6:	6041      	str	r1, [r0, #4]
  2e8fb8:	589a      	ldr	r2, [r3, r2]
  2e8fba:	1c13      	adds	r3, r2, #0
  2e8fbc:	3308      	adds	r3, #8
  2e8fbe:	323c      	adds	r2, #60
  2e8fc0:	6003      	str	r3, [r0, #0]
  2e8fc2:	6082      	str	r2, [r0, #8]
  2e8fc4:	4770      	bx	lr
  2e8fc6:	46c0      	nop			(mov r8, r8)
  2e8fc8:	0038abd0 	.word	0x0038abd0
  2e8fcc:	00002374 	.word	0x00002374
