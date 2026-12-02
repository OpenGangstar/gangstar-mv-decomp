/* _ZN14ScriptCommands17ActorAllowCatchupC2EP6Script
 * ScriptCommands::ActorAllowCatchup::ActorAllowCatchup(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47388
 * Address: 0x002e879d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47388
 * Status: analysis listing
 */

002e879c <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script>:
  2e879c:	2200      	movs	r2, #0
  2e879e:	4b06      	ldr	r3, [pc, #24]	(2e87b8 <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script+0x1c>)
  2e87a0:	6142      	str	r2, [r0, #20]
  2e87a2:	4a06      	ldr	r2, [pc, #24]	(2e87bc <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script+0x20>)
  2e87a4:	447b      	add	r3, pc
  2e87a6:	6041      	str	r1, [r0, #4]
  2e87a8:	589a      	ldr	r2, [r3, r2]
  2e87aa:	1c13      	adds	r3, r2, #0
  2e87ac:	3308      	adds	r3, #8
  2e87ae:	323c      	adds	r2, #60
  2e87b0:	6003      	str	r3, [r0, #0]
  2e87b2:	6082      	str	r2, [r0, #8]
  2e87b4:	4770      	bx	lr
  2e87b6:	46c0      	nop			(mov r8, r8)
  2e87b8:	0038b3e0 	.word	0x0038b3e0
  2e87bc:	00000f80 	.word	0x00000f80
