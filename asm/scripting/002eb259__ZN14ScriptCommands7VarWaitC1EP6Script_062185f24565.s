/* _ZN14ScriptCommands7VarWaitC1EP6Script
 * ScriptCommands::VarWait::VarWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69773
 * Address: 0x002eb259  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69773
 * Status: analysis listing
 */

002eb258 <_ZN14ScriptCommands7VarWaitC1EP6Script>:
  2eb258:	2200      	movs	r2, #0
  2eb25a:	4b07      	ldr	r3, [pc, #28]	(2eb278 <_ZN14ScriptCommands7VarWaitC1EP6Script+0x20>)
  2eb25c:	60c2      	str	r2, [r0, #12]
  2eb25e:	6102      	str	r2, [r0, #16]
  2eb260:	6142      	str	r2, [r0, #20]
  2eb262:	4a06      	ldr	r2, [pc, #24]	(2eb27c <_ZN14ScriptCommands7VarWaitC1EP6Script+0x24>)
  2eb264:	447b      	add	r3, pc
  2eb266:	6041      	str	r1, [r0, #4]
  2eb268:	589a      	ldr	r2, [r3, r2]
  2eb26a:	1c13      	adds	r3, r2, #0
  2eb26c:	3308      	adds	r3, #8
  2eb26e:	3234      	adds	r2, #52
  2eb270:	6003      	str	r3, [r0, #0]
  2eb272:	6082      	str	r2, [r0, #8]
  2eb274:	4770      	bx	lr
  2eb276:	46c0      	nop			(mov r8, r8)
  2eb278:	00388920 	.word	0x00388920
  2eb27c:	00003194 	.word	0x00003194
