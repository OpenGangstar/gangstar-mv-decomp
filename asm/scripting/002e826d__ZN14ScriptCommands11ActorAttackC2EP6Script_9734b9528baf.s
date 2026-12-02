/* _ZN14ScriptCommands11ActorAttackC2EP6Script
 * ScriptCommands::ActorAttack::ActorAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56975
 * Address: 0x002e826d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56975
 * Status: analysis listing
 */

002e826c <_ZN14ScriptCommands11ActorAttackC2EP6Script>:
  2e826c:	2200      	movs	r2, #0
  2e826e:	4b06      	ldr	r3, [pc, #24]	(2e8288 <_ZN14ScriptCommands11ActorAttackC2EP6Script+0x1c>)
  2e8270:	6182      	str	r2, [r0, #24]
  2e8272:	6202      	str	r2, [r0, #32]
  2e8274:	4a05      	ldr	r2, [pc, #20]	(2e828c <_ZN14ScriptCommands11ActorAttackC2EP6Script+0x20>)
  2e8276:	447b      	add	r3, pc
  2e8278:	6041      	str	r1, [r0, #4]
  2e827a:	589a      	ldr	r2, [r3, r2]
  2e827c:	1c13      	adds	r3, r2, #0
  2e827e:	3308      	adds	r3, #8
  2e8280:	323c      	adds	r2, #60
  2e8282:	6003      	str	r3, [r0, #0]
  2e8284:	6082      	str	r2, [r0, #8]
  2e8286:	4770      	bx	lr
  2e8288:	0038b90e 	.word	0x0038b90e
  2e828c:	00003054 	.word	0x00003054
