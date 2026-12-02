/* _ZN14ScriptCommands16ActorEquipWeaponC2EP6Script
 * ScriptCommands::ActorEquipWeapon::ActorEquipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50588
 * Address: 0x002e9259  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50588
 * Status: analysis listing
 */

002e9258 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script>:
  2e9258:	2200      	movs	r2, #0
  2e925a:	4b06      	ldr	r3, [pc, #24]	(2e9274 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script+0x1c>)
  2e925c:	6142      	str	r2, [r0, #20]
  2e925e:	4a06      	ldr	r2, [pc, #24]	(2e9278 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script+0x20>)
  2e9260:	447b      	add	r3, pc
  2e9262:	6041      	str	r1, [r0, #4]
  2e9264:	589a      	ldr	r2, [r3, r2]
  2e9266:	1c13      	adds	r3, r2, #0
  2e9268:	3308      	adds	r3, #8
  2e926a:	323c      	adds	r2, #60
  2e926c:	6003      	str	r3, [r0, #0]
  2e926e:	6082      	str	r2, [r0, #8]
  2e9270:	4770      	bx	lr
  2e9272:	46c0      	nop			(mov r8, r8)
  2e9274:	0038a924 	.word	0x0038a924
  2e9278:	000025f0 	.word	0x000025f0
