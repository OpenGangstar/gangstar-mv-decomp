/* _ZN14ScriptCommands13ActorCanFightC2EP6Script
 * ScriptCommands::ActorCanFight::ActorCanFight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47073
 * Address: 0x002e97c5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47073
 * Status: analysis listing
 */

002e97c4 <_ZN14ScriptCommands13ActorCanFightC2EP6Script>:
  2e97c4:	2200      	movs	r2, #0
  2e97c6:	4b06      	ldr	r3, [pc, #24]	(2e97e0 <_ZN14ScriptCommands13ActorCanFightC2EP6Script+0x1c>)
  2e97c8:	6182      	str	r2, [r0, #24]
  2e97ca:	4a06      	ldr	r2, [pc, #24]	(2e97e4 <_ZN14ScriptCommands13ActorCanFightC2EP6Script+0x20>)
  2e97cc:	447b      	add	r3, pc
  2e97ce:	6041      	str	r1, [r0, #4]
  2e97d0:	589a      	ldr	r2, [r3, r2]
  2e97d2:	1c13      	adds	r3, r2, #0
  2e97d4:	3308      	adds	r3, #8
  2e97d6:	323c      	adds	r2, #60
  2e97d8:	6003      	str	r3, [r0, #0]
  2e97da:	6082      	str	r2, [r0, #8]
  2e97dc:	4770      	bx	lr
  2e97de:	46c0      	nop			(mov r8, r8)
  2e97e0:	0038a3b8 	.word	0x0038a3b8
  2e97e4:	00002eb8 	.word	0x00002eb8
