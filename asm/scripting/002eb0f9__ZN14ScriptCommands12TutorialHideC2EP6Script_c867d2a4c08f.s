/* _ZN14ScriptCommands12TutorialHideC2EP6Script
 * ScriptCommands::TutorialHide::TutorialHide(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67908
 * Address: 0x002eb0f9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67908
 * Status: analysis listing
 */

002eb0f8 <_ZN14ScriptCommands12TutorialHideC2EP6Script>:
  2eb0f8:	2200      	movs	r2, #0
  2eb0fa:	4b06      	ldr	r3, [pc, #24]	(2eb114 <_ZN14ScriptCommands12TutorialHideC2EP6Script+0x1c>)
  2eb0fc:	60c2      	str	r2, [r0, #12]
  2eb0fe:	4a06      	ldr	r2, [pc, #24]	(2eb118 <_ZN14ScriptCommands12TutorialHideC2EP6Script+0x20>)
  2eb100:	447b      	add	r3, pc
  2eb102:	6041      	str	r1, [r0, #4]
  2eb104:	589a      	ldr	r2, [r3, r2]
  2eb106:	1c13      	adds	r3, r2, #0
  2eb108:	3308      	adds	r3, #8
  2eb10a:	3234      	adds	r2, #52
  2eb10c:	6003      	str	r3, [r0, #0]
  2eb10e:	6082      	str	r2, [r0, #8]
  2eb110:	4770      	bx	lr
  2eb112:	46c0      	nop			(mov r8, r8)
  2eb114:	00388a84 	.word	0x00388a84
  2eb118:	000005cc 	.word	0x000005cc
