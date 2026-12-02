/* _ZN14ScriptCommands17ActorStopShootingC1EP6Script
 * ScriptCommands::ActorStopShooting::ActorStopShooting(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66880
 * Address: 0x002e915d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66880
 * Status: analysis listing
 */

002e915c <_ZN14ScriptCommands17ActorStopShootingC1EP6Script>:
  2e915c:	2200      	movs	r2, #0
  2e915e:	4b06      	ldr	r3, [pc, #24]	(2e9178 <_ZN14ScriptCommands17ActorStopShootingC1EP6Script+0x1c>)
  2e9160:	6142      	str	r2, [r0, #20]
  2e9162:	4a06      	ldr	r2, [pc, #24]	(2e917c <_ZN14ScriptCommands17ActorStopShootingC1EP6Script+0x20>)
  2e9164:	447b      	add	r3, pc
  2e9166:	6041      	str	r1, [r0, #4]
  2e9168:	589a      	ldr	r2, [r3, r2]
  2e916a:	1c13      	adds	r3, r2, #0
  2e916c:	3308      	adds	r3, #8
  2e916e:	323c      	adds	r2, #60
  2e9170:	6003      	str	r3, [r0, #0]
  2e9172:	6082      	str	r2, [r0, #8]
  2e9174:	4770      	bx	lr
  2e9176:	46c0      	nop			(mov r8, r8)
  2e9178:	0038aa20 	.word	0x0038aa20
  2e917c:	0000242c 	.word	0x0000242c
