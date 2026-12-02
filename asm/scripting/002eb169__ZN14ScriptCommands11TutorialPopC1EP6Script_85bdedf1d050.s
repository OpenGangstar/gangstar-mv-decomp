/* _ZN14ScriptCommands11TutorialPopC1EP6Script
 * ScriptCommands::TutorialPop::TutorialPop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57177
 * Address: 0x002eb169  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57177
 * Status: analysis listing
 */

002eb168 <_ZN14ScriptCommands11TutorialPopC1EP6Script>:
  2eb168:	2200      	movs	r2, #0
  2eb16a:	4b07      	ldr	r3, [pc, #28]	(2eb188 <_ZN14ScriptCommands11TutorialPopC1EP6Script+0x20>)
  2eb16c:	60c2      	str	r2, [r0, #12]
  2eb16e:	6102      	str	r2, [r0, #16]
  2eb170:	6142      	str	r2, [r0, #20]
  2eb172:	4a06      	ldr	r2, [pc, #24]	(2eb18c <_ZN14ScriptCommands11TutorialPopC1EP6Script+0x24>)
  2eb174:	447b      	add	r3, pc
  2eb176:	6041      	str	r1, [r0, #4]
  2eb178:	589a      	ldr	r2, [r3, r2]
  2eb17a:	1c13      	adds	r3, r2, #0
  2eb17c:	3308      	adds	r3, #8
  2eb17e:	3234      	adds	r2, #52
  2eb180:	6003      	str	r3, [r0, #0]
  2eb182:	6082      	str	r2, [r0, #8]
  2eb184:	4770      	bx	lr
  2eb186:	46c0      	nop			(mov r8, r8)
  2eb188:	00388a10 	.word	0x00388a10
  2eb18c:	00000b7c 	.word	0x00000b7c
