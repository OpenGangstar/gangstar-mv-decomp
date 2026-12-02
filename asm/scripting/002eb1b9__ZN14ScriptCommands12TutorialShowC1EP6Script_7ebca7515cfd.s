/* _ZN14ScriptCommands12TutorialShowC1EP6Script
 * ScriptCommands::TutorialShow::TutorialShow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57761
 * Address: 0x002eb1b9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57761
 * Status: analysis listing
 */

002eb1b8 <_ZN14ScriptCommands12TutorialShowC1EP6Script>:
  2eb1b8:	2200      	movs	r2, #0
  2eb1ba:	4b07      	ldr	r3, [pc, #28]	(2eb1d8 <_ZN14ScriptCommands12TutorialShowC1EP6Script+0x20>)
  2eb1bc:	60c2      	str	r2, [r0, #12]
  2eb1be:	6102      	str	r2, [r0, #16]
  2eb1c0:	6142      	str	r2, [r0, #20]
  2eb1c2:	4a06      	ldr	r2, [pc, #24]	(2eb1dc <_ZN14ScriptCommands12TutorialShowC1EP6Script+0x24>)
  2eb1c4:	447b      	add	r3, pc
  2eb1c6:	6041      	str	r1, [r0, #4]
  2eb1c8:	589a      	ldr	r2, [r3, r2]
  2eb1ca:	1c13      	adds	r3, r2, #0
  2eb1cc:	3308      	adds	r3, #8
  2eb1ce:	3234      	adds	r2, #52
  2eb1d0:	6003      	str	r3, [r0, #0]
  2eb1d2:	6082      	str	r2, [r0, #8]
  2eb1d4:	4770      	bx	lr
  2eb1d6:	46c0      	nop			(mov r8, r8)
  2eb1d8:	003889c0 	.word	0x003889c0
  2eb1dc:	000009a8 	.word	0x000009a8
