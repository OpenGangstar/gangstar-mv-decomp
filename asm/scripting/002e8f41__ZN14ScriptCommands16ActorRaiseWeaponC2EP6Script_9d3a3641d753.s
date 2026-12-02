/* _ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script
 * ScriptCommands::ActorRaiseWeapon::ActorRaiseWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55759
 * Address: 0x002e8f41  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55759
 * Status: analysis listing
 */

002e8f40 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script>:
  2e8f40:	2200      	movs	r2, #0
  2e8f42:	4b06      	ldr	r3, [pc, #24]	(2e8f5c <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script+0x1c>)
  2e8f44:	6142      	str	r2, [r0, #20]
  2e8f46:	4a06      	ldr	r2, [pc, #24]	(2e8f60 <_ZN14ScriptCommands16ActorRaiseWeaponC2EP6Script+0x20>)
  2e8f48:	447b      	add	r3, pc
  2e8f4a:	6041      	str	r1, [r0, #4]
  2e8f4c:	589a      	ldr	r2, [r3, r2]
  2e8f4e:	1c13      	adds	r3, r2, #0
  2e8f50:	3308      	adds	r3, #8
  2e8f52:	323c      	adds	r2, #60
  2e8f54:	6003      	str	r3, [r0, #0]
  2e8f56:	6082      	str	r2, [r0, #8]
  2e8f58:	4770      	bx	lr
  2e8f5a:	46c0      	nop			(mov r8, r8)
  2e8f5c:	0038ac3c 	.word	0x0038ac3c
  2e8f60:	00000674 	.word	0x00000674
