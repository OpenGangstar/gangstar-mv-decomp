/* _ZN14ScriptCommands11TutorialPopC2EP6Script
 * ScriptCommands::TutorialPop::TutorialPop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70137
 * Address: 0x002eb141  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70137
 * Status: analysis listing
 */

002eb140 <_ZN14ScriptCommands11TutorialPopC2EP6Script>:
  2eb140:	2200      	movs	r2, #0
  2eb142:	4b07      	ldr	r3, [pc, #28]	(2eb160 <_ZN14ScriptCommands11TutorialPopC2EP6Script+0x20>)
  2eb144:	60c2      	str	r2, [r0, #12]
  2eb146:	6102      	str	r2, [r0, #16]
  2eb148:	6142      	str	r2, [r0, #20]
  2eb14a:	4a06      	ldr	r2, [pc, #24]	(2eb164 <_ZN14ScriptCommands11TutorialPopC2EP6Script+0x24>)
  2eb14c:	447b      	add	r3, pc
  2eb14e:	6041      	str	r1, [r0, #4]
  2eb150:	589a      	ldr	r2, [r3, r2]
  2eb152:	1c13      	adds	r3, r2, #0
  2eb154:	3308      	adds	r3, #8
  2eb156:	3234      	adds	r2, #52
  2eb158:	6003      	str	r3, [r0, #0]
  2eb15a:	6082      	str	r2, [r0, #8]
  2eb15c:	4770      	bx	lr
  2eb15e:	46c0      	nop			(mov r8, r8)
  2eb160:	00388a38 	.word	0x00388a38
  2eb164:	00000b7c 	.word	0x00000b7c
