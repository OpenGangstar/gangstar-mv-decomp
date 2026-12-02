/* _ZN14ScriptCommands17ActorReloadWeaponC1EP6Script
 * ScriptCommands::ActorReloadWeapon::ActorReloadWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68415
 * Address: 0x002e9235  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68415
 * Status: analysis listing
 */

002e9234 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script>:
  2e9234:	2200      	movs	r2, #0
  2e9236:	4b06      	ldr	r3, [pc, #24]	(2e9250 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script+0x1c>)
  2e9238:	6142      	str	r2, [r0, #20]
  2e923a:	4a06      	ldr	r2, [pc, #24]	(2e9254 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script+0x20>)
  2e923c:	447b      	add	r3, pc
  2e923e:	6041      	str	r1, [r0, #4]
  2e9240:	589a      	ldr	r2, [r3, r2]
  2e9242:	1c13      	adds	r3, r2, #0
  2e9244:	3308      	adds	r3, #8
  2e9246:	323c      	adds	r2, #60
  2e9248:	6003      	str	r3, [r0, #0]
  2e924a:	6082      	str	r2, [r0, #8]
  2e924c:	4770      	bx	lr
  2e924e:	46c0      	nop			(mov r8, r8)
  2e9250:	0038a948 	.word	0x0038a948
  2e9254:	00002a8c 	.word	0x00002a8c
