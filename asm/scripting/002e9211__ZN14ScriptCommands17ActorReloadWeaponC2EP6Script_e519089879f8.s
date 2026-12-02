/* _ZN14ScriptCommands17ActorReloadWeaponC2EP6Script
 * ScriptCommands::ActorReloadWeapon::ActorReloadWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53100
 * Address: 0x002e9211  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53100
 * Status: analysis listing
 */

002e9210 <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script>:
  2e9210:	2200      	movs	r2, #0
  2e9212:	4b06      	ldr	r3, [pc, #24]	(2e922c <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script+0x1c>)
  2e9214:	6142      	str	r2, [r0, #20]
  2e9216:	4a06      	ldr	r2, [pc, #24]	(2e9230 <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script+0x20>)
  2e9218:	447b      	add	r3, pc
  2e921a:	6041      	str	r1, [r0, #4]
  2e921c:	589a      	ldr	r2, [r3, r2]
  2e921e:	1c13      	adds	r3, r2, #0
  2e9220:	3308      	adds	r3, #8
  2e9222:	323c      	adds	r2, #60
  2e9224:	6003      	str	r3, [r0, #0]
  2e9226:	6082      	str	r2, [r0, #8]
  2e9228:	4770      	bx	lr
  2e922a:	46c0      	nop			(mov r8, r8)
  2e922c:	0038a96c 	.word	0x0038a96c
  2e9230:	00002a8c 	.word	0x00002a8c
