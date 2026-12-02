/* _ZN14ScriptCommands6VarSetC2EP6Script
 * ScriptCommands::VarSet::VarSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64358
 * Address: 0x002eb1e1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64358
 * Status: analysis listing
 */

002eb1e0 <_ZN14ScriptCommands6VarSetC2EP6Script>:
  2eb1e0:	2200      	movs	r2, #0
  2eb1e2:	4b07      	ldr	r3, [pc, #28]	(2eb200 <_ZN14ScriptCommands6VarSetC2EP6Script+0x20>)
  2eb1e4:	60c2      	str	r2, [r0, #12]
  2eb1e6:	6102      	str	r2, [r0, #16]
  2eb1e8:	6142      	str	r2, [r0, #20]
  2eb1ea:	4a06      	ldr	r2, [pc, #24]	(2eb204 <_ZN14ScriptCommands6VarSetC2EP6Script+0x24>)
  2eb1ec:	447b      	add	r3, pc
  2eb1ee:	6041      	str	r1, [r0, #4]
  2eb1f0:	589a      	ldr	r2, [r3, r2]
  2eb1f2:	1c13      	adds	r3, r2, #0
  2eb1f4:	3308      	adds	r3, #8
  2eb1f6:	3234      	adds	r2, #52
  2eb1f8:	6003      	str	r3, [r0, #0]
  2eb1fa:	6082      	str	r2, [r0, #8]
  2eb1fc:	4770      	bx	lr
  2eb1fe:	46c0      	nop			(mov r8, r8)
  2eb200:	00388998 	.word	0x00388998
  2eb204:	000010cc 	.word	0x000010cc
