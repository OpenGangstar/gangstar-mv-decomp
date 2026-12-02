/* _ZN14ScriptCommands11ActorGetOutC1EP6Script
 * ScriptCommands::ActorGetOut::ActorGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71853
 * Address: 0x002e85f1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71853
 * Status: analysis listing
 */

002e85f0 <_ZN14ScriptCommands11ActorGetOutC1EP6Script>:
  2e85f0:	2200      	movs	r2, #0
  2e85f2:	4b06      	ldr	r3, [pc, #24]	(2e860c <_ZN14ScriptCommands11ActorGetOutC1EP6Script+0x1c>)
  2e85f4:	6182      	str	r2, [r0, #24]
  2e85f6:	4a06      	ldr	r2, [pc, #24]	(2e8610 <_ZN14ScriptCommands11ActorGetOutC1EP6Script+0x20>)
  2e85f8:	447b      	add	r3, pc
  2e85fa:	6041      	str	r1, [r0, #4]
  2e85fc:	589a      	ldr	r2, [r3, r2]
  2e85fe:	1c13      	adds	r3, r2, #0
  2e8600:	3308      	adds	r3, #8
  2e8602:	323c      	adds	r2, #60
  2e8604:	6003      	str	r3, [r0, #0]
  2e8606:	6082      	str	r2, [r0, #8]
  2e8608:	4770      	bx	lr
  2e860a:	46c0      	nop			(mov r8, r8)
  2e860c:	0038b58c 	.word	0x0038b58c
  2e8610:	000011f8 	.word	0x000011f8
