/* _ZN14ScriptCommands13ActorMeleeHitC2EP6Script
 * ScriptCommands::ActorMeleeHit::ActorMeleeHit(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49479
 * Address: 0x002e8fd1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49479
 * Status: analysis listing
 */

002e8fd0 <_ZN14ScriptCommands13ActorMeleeHitC2EP6Script>:
  2e8fd0:	2200      	movs	r2, #0
  2e8fd2:	4b06      	ldr	r3, [pc, #24]	(2e8fec <_ZN14ScriptCommands13ActorMeleeHitC2EP6Script+0x1c>)
  2e8fd4:	6142      	str	r2, [r0, #20]
  2e8fd6:	4a06      	ldr	r2, [pc, #24]	(2e8ff0 <_ZN14ScriptCommands13ActorMeleeHitC2EP6Script+0x20>)
  2e8fd8:	447b      	add	r3, pc
  2e8fda:	6041      	str	r1, [r0, #4]
  2e8fdc:	589a      	ldr	r2, [r3, r2]
  2e8fde:	1c13      	adds	r3, r2, #0
  2e8fe0:	3308      	adds	r3, #8
  2e8fe2:	323c      	adds	r2, #60
  2e8fe4:	6003      	str	r3, [r0, #0]
  2e8fe6:	6082      	str	r2, [r0, #8]
  2e8fe8:	4770      	bx	lr
  2e8fea:	46c0      	nop			(mov r8, r8)
  2e8fec:	0038abac 	.word	0x0038abac
  2e8ff0:	00002660 	.word	0x00002660
