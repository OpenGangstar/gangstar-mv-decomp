/* _ZN14ScriptCommands16ActorLowerWeaponC2EP6Script
 * ScriptCommands::ActorLowerWeapon::ActorLowerWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60289
 * Address: 0x002e8f89  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60289
 * Status: analysis listing
 */

002e8f88 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script>:
  2e8f88:	2200      	movs	r2, #0
  2e8f8a:	4b06      	ldr	r3, [pc, #24]	(2e8fa4 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script+0x1c>)
  2e8f8c:	6142      	str	r2, [r0, #20]
  2e8f8e:	4a06      	ldr	r2, [pc, #24]	(2e8fa8 <_ZN14ScriptCommands16ActorLowerWeaponC2EP6Script+0x20>)
  2e8f90:	447b      	add	r3, pc
  2e8f92:	6041      	str	r1, [r0, #4]
  2e8f94:	589a      	ldr	r2, [r3, r2]
  2e8f96:	1c13      	adds	r3, r2, #0
  2e8f98:	3308      	adds	r3, #8
  2e8f9a:	323c      	adds	r2, #60
  2e8f9c:	6003      	str	r3, [r0, #0]
  2e8f9e:	6082      	str	r2, [r0, #8]
  2e8fa0:	4770      	bx	lr
  2e8fa2:	46c0      	nop			(mov r8, r8)
  2e8fa4:	0038abf4 	.word	0x0038abf4
  2e8fa8:	00002374 	.word	0x00002374
