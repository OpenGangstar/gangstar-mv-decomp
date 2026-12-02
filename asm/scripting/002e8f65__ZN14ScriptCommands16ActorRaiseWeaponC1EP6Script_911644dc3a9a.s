/* _ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script
 * ScriptCommands::ActorRaiseWeapon::ActorRaiseWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69323
 * Address: 0x002e8f65  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69323
 * Status: analysis listing
 */

002e8f64 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script>:
  2e8f64:	2200      	movs	r2, #0
  2e8f66:	4b06      	ldr	r3, [pc, #24]	(2e8f80 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script+0x1c>)
  2e8f68:	6142      	str	r2, [r0, #20]
  2e8f6a:	4a06      	ldr	r2, [pc, #24]	(2e8f84 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script+0x20>)
  2e8f6c:	447b      	add	r3, pc
  2e8f6e:	6041      	str	r1, [r0, #4]
  2e8f70:	589a      	ldr	r2, [r3, r2]
  2e8f72:	1c13      	adds	r3, r2, #0
  2e8f74:	3308      	adds	r3, #8
  2e8f76:	323c      	adds	r2, #60
  2e8f78:	6003      	str	r3, [r0, #0]
  2e8f7a:	6082      	str	r2, [r0, #8]
  2e8f7c:	4770      	bx	lr
  2e8f7e:	46c0      	nop			(mov r8, r8)
  2e8f80:	0038ac18 	.word	0x0038ac18
  2e8f84:	00000674 	.word	0x00000674
