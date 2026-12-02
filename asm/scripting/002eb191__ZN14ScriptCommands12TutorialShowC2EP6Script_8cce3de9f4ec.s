/* _ZN14ScriptCommands12TutorialShowC2EP6Script
 * ScriptCommands::TutorialShow::TutorialShow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48638
 * Address: 0x002eb191  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48638
 * Status: analysis listing
 */

002eb190 <_ZN14ScriptCommands12TutorialShowC2EP6Script>:
  2eb190:	2200      	movs	r2, #0
  2eb192:	4b07      	ldr	r3, [pc, #28]	(2eb1b0 <_ZN14ScriptCommands12TutorialShowC2EP6Script+0x20>)
  2eb194:	60c2      	str	r2, [r0, #12]
  2eb196:	6102      	str	r2, [r0, #16]
  2eb198:	6142      	str	r2, [r0, #20]
  2eb19a:	4a06      	ldr	r2, [pc, #24]	(2eb1b4 <_ZN14ScriptCommands12TutorialShowC2EP6Script+0x24>)
  2eb19c:	447b      	add	r3, pc
  2eb19e:	6041      	str	r1, [r0, #4]
  2eb1a0:	589a      	ldr	r2, [r3, r2]
  2eb1a2:	1c13      	adds	r3, r2, #0
  2eb1a4:	3308      	adds	r3, #8
  2eb1a6:	3234      	adds	r2, #52
  2eb1a8:	6003      	str	r3, [r0, #0]
  2eb1aa:	6082      	str	r2, [r0, #8]
  2eb1ac:	4770      	bx	lr
  2eb1ae:	46c0      	nop			(mov r8, r8)
  2eb1b0:	003889e8 	.word	0x003889e8
  2eb1b4:	000009a8 	.word	0x000009a8
