/* _ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script
 * ScriptCommands::ActorUpdateHurdle::ActorUpdateHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68240
 * Address: 0x002e8489  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68240
 * Status: analysis listing
 */

002e8488 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script>:
  2e8488:	2200      	movs	r2, #0
  2e848a:	4b06      	ldr	r3, [pc, #24]	(2e84a4 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script+0x1c>)
  2e848c:	6142      	str	r2, [r0, #20]
  2e848e:	4a06      	ldr	r2, [pc, #24]	(2e84a8 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script+0x20>)
  2e8490:	447b      	add	r3, pc
  2e8492:	6041      	str	r1, [r0, #4]
  2e8494:	589a      	ldr	r2, [r3, r2]
  2e8496:	1c13      	adds	r3, r2, #0
  2e8498:	3308      	adds	r3, #8
  2e849a:	323c      	adds	r2, #60
  2e849c:	6003      	str	r3, [r0, #0]
  2e849e:	6082      	str	r2, [r0, #8]
  2e84a0:	4770      	bx	lr
  2e84a2:	46c0      	nop			(mov r8, r8)
  2e84a4:	0038b6f4 	.word	0x0038b6f4
  2e84a8:	00001cb4 	.word	0x00001cb4
