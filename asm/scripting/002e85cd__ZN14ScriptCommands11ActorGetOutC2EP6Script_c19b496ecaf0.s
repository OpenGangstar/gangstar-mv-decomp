/* _ZN14ScriptCommands11ActorGetOutC2EP6Script
 * ScriptCommands::ActorGetOut::ActorGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55107
 * Address: 0x002e85cd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55107
 * Status: analysis listing
 */

002e85cc <_ZN14ScriptCommands11ActorGetOutC2EP6Script>:
  2e85cc:	2200      	movs	r2, #0
  2e85ce:	4b06      	ldr	r3, [pc, #24]	(2e85e8 <_ZN14ScriptCommands11ActorGetOutC2EP6Script+0x1c>)
  2e85d0:	6182      	str	r2, [r0, #24]
  2e85d2:	4a06      	ldr	r2, [pc, #24]	(2e85ec <_ZN14ScriptCommands11ActorGetOutC2EP6Script+0x20>)
  2e85d4:	447b      	add	r3, pc
  2e85d6:	6041      	str	r1, [r0, #4]
  2e85d8:	589a      	ldr	r2, [r3, r2]
  2e85da:	1c13      	adds	r3, r2, #0
  2e85dc:	3308      	adds	r3, #8
  2e85de:	323c      	adds	r2, #60
  2e85e0:	6003      	str	r3, [r0, #0]
  2e85e2:	6082      	str	r2, [r0, #8]
  2e85e4:	4770      	bx	lr
  2e85e6:	46c0      	nop			(mov r8, r8)
  2e85e8:	0038b5b0 	.word	0x0038b5b0
  2e85ec:	000011f8 	.word	0x000011f8
