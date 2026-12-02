/* _ZN14ScriptCommands13ActorShutdownC2EP6Script
 * ScriptCommands::ActorShutdown::ActorShutdown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60940
 * Address: 0x002e8bd5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60940
 * Status: analysis listing
 */

002e8bd4 <_ZN14ScriptCommands13ActorShutdownC2EP6Script>:
  2e8bd4:	2200      	movs	r2, #0
  2e8bd6:	4b06      	ldr	r3, [pc, #24]	(2e8bf0 <_ZN14ScriptCommands13ActorShutdownC2EP6Script+0x1c>)
  2e8bd8:	6142      	str	r2, [r0, #20]
  2e8bda:	4a06      	ldr	r2, [pc, #24]	(2e8bf4 <_ZN14ScriptCommands13ActorShutdownC2EP6Script+0x20>)
  2e8bdc:	447b      	add	r3, pc
  2e8bde:	6041      	str	r1, [r0, #4]
  2e8be0:	589a      	ldr	r2, [r3, r2]
  2e8be2:	1c13      	adds	r3, r2, #0
  2e8be4:	3308      	adds	r3, #8
  2e8be6:	323c      	adds	r2, #60
  2e8be8:	6003      	str	r3, [r0, #0]
  2e8bea:	6082      	str	r2, [r0, #8]
  2e8bec:	4770      	bx	lr
  2e8bee:	46c0      	nop			(mov r8, r8)
  2e8bf0:	0038afa8 	.word	0x0038afa8
  2e8bf4:	00001328 	.word	0x00001328
