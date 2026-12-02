/* _ZN14ScriptCommands11ActorReloadC2EP6Script
 * ScriptCommands::ActorReload::ActorReload(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64452
 * Address: 0x002e91c9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64452
 * Status: analysis listing
 */

002e91c8 <_ZN14ScriptCommands11ActorReloadC2EP6Script>:
  2e91c8:	2200      	movs	r2, #0
  2e91ca:	4b06      	ldr	r3, [pc, #24]	(2e91e4 <_ZN14ScriptCommands11ActorReloadC2EP6Script+0x1c>)
  2e91cc:	6142      	str	r2, [r0, #20]
  2e91ce:	4a06      	ldr	r2, [pc, #24]	(2e91e8 <_ZN14ScriptCommands11ActorReloadC2EP6Script+0x20>)
  2e91d0:	447b      	add	r3, pc
  2e91d2:	6041      	str	r1, [r0, #4]
  2e91d4:	589a      	ldr	r2, [r3, r2]
  2e91d6:	1c13      	adds	r3, r2, #0
  2e91d8:	3308      	adds	r3, #8
  2e91da:	323c      	adds	r2, #60
  2e91dc:	6003      	str	r3, [r0, #0]
  2e91de:	6082      	str	r2, [r0, #8]
  2e91e0:	4770      	bx	lr
  2e91e2:	46c0      	nop			(mov r8, r8)
  2e91e4:	0038a9b4 	.word	0x0038a9b4
  2e91e8:	00003104 	.word	0x00003104
