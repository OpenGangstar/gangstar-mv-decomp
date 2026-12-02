/* _ZN14ScriptCommands14ActorMeleeKickC1EP6Script
 * ScriptCommands::ActorMeleeKick::ActorMeleeKick(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49230
 * Address: 0x002e903d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49230
 * Status: analysis listing
 */

002e903c <_ZN14ScriptCommands14ActorMeleeKickC1EP6Script>:
  2e903c:	2200      	movs	r2, #0
  2e903e:	4b06      	ldr	r3, [pc, #24]	(2e9058 <_ZN14ScriptCommands14ActorMeleeKickC1EP6Script+0x1c>)
  2e9040:	6142      	str	r2, [r0, #20]
  2e9042:	4a06      	ldr	r2, [pc, #24]	(2e905c <_ZN14ScriptCommands14ActorMeleeKickC1EP6Script+0x20>)
  2e9044:	447b      	add	r3, pc
  2e9046:	6041      	str	r1, [r0, #4]
  2e9048:	589a      	ldr	r2, [r3, r2]
  2e904a:	1c13      	adds	r3, r2, #0
  2e904c:	3308      	adds	r3, #8
  2e904e:	323c      	adds	r2, #60
  2e9050:	6003      	str	r3, [r0, #0]
  2e9052:	6082      	str	r2, [r0, #8]
  2e9054:	4770      	bx	lr
  2e9056:	46c0      	nop			(mov r8, r8)
  2e9058:	0038ab40 	.word	0x0038ab40
  2e905c:	00002240 	.word	0x00002240
