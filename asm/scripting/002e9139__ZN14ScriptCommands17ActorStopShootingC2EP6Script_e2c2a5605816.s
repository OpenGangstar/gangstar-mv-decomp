/* _ZN14ScriptCommands17ActorStopShootingC2EP6Script
 * ScriptCommands::ActorStopShooting::ActorStopShooting(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47438
 * Address: 0x002e9139  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47438
 * Status: analysis listing
 */

002e9138 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script>:
  2e9138:	2200      	movs	r2, #0
  2e913a:	4b06      	ldr	r3, [pc, #24]	(2e9154 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script+0x1c>)
  2e913c:	6142      	str	r2, [r0, #20]
  2e913e:	4a06      	ldr	r2, [pc, #24]	(2e9158 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script+0x20>)
  2e9140:	447b      	add	r3, pc
  2e9142:	6041      	str	r1, [r0, #4]
  2e9144:	589a      	ldr	r2, [r3, r2]
  2e9146:	1c13      	adds	r3, r2, #0
  2e9148:	3308      	adds	r3, #8
  2e914a:	323c      	adds	r2, #60
  2e914c:	6003      	str	r3, [r0, #0]
  2e914e:	6082      	str	r2, [r0, #8]
  2e9150:	4770      	bx	lr
  2e9152:	46c0      	nop			(mov r8, r8)
  2e9154:	0038aa44 	.word	0x0038aa44
  2e9158:	0000242c 	.word	0x0000242c
