/* _ZN14ScriptCommands12TutorialHideC1EP6Script
 * ScriptCommands::TutorialHide::TutorialHide(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55457
 * Address: 0x002eb11d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55457
 * Status: analysis listing
 */

002eb11c <_ZN14ScriptCommands12TutorialHideC1EP6Script>:
  2eb11c:	2200      	movs	r2, #0
  2eb11e:	4b06      	ldr	r3, [pc, #24]	(2eb138 <_ZN14ScriptCommands12TutorialHideC1EP6Script+0x1c>)
  2eb120:	60c2      	str	r2, [r0, #12]
  2eb122:	4a06      	ldr	r2, [pc, #24]	(2eb13c <_ZN14ScriptCommands12TutorialHideC1EP6Script+0x20>)
  2eb124:	447b      	add	r3, pc
  2eb126:	6041      	str	r1, [r0, #4]
  2eb128:	589a      	ldr	r2, [r3, r2]
  2eb12a:	1c13      	adds	r3, r2, #0
  2eb12c:	3308      	adds	r3, #8
  2eb12e:	3234      	adds	r2, #52
  2eb130:	6003      	str	r3, [r0, #0]
  2eb132:	6082      	str	r2, [r0, #8]
  2eb134:	4770      	bx	lr
  2eb136:	46c0      	nop			(mov r8, r8)
  2eb138:	00388a60 	.word	0x00388a60
  2eb13c:	000005cc 	.word	0x000005cc
