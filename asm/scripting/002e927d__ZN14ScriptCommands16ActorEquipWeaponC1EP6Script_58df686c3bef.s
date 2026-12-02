/* _ZN14ScriptCommands16ActorEquipWeaponC1EP6Script
 * ScriptCommands::ActorEquipWeapon::ActorEquipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60246
 * Address: 0x002e927d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60246
 * Status: analysis listing
 */

002e927c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script>:
  2e927c:	2200      	movs	r2, #0
  2e927e:	4b06      	ldr	r3, [pc, #24]	(2e9298 <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script+0x1c>)
  2e9280:	6142      	str	r2, [r0, #20]
  2e9282:	4a06      	ldr	r2, [pc, #24]	(2e929c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script+0x20>)
  2e9284:	447b      	add	r3, pc
  2e9286:	6041      	str	r1, [r0, #4]
  2e9288:	589a      	ldr	r2, [r3, r2]
  2e928a:	1c13      	adds	r3, r2, #0
  2e928c:	3308      	adds	r3, #8
  2e928e:	323c      	adds	r2, #60
  2e9290:	6003      	str	r3, [r0, #0]
  2e9292:	6082      	str	r2, [r0, #8]
  2e9294:	4770      	bx	lr
  2e9296:	46c0      	nop			(mov r8, r8)
  2e9298:	0038a900 	.word	0x0038a900
  2e929c:	000025f0 	.word	0x000025f0
