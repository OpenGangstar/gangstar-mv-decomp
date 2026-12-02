/* _ZN14ScriptCommands15StoryWaitBeatenC2EP6Script
 * ScriptCommands::StoryWaitBeaten::StoryWaitBeaten(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53612
 * Address: 0x002eaae9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53612
 * Status: analysis listing
 */

002eaae8 <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script>:
  2eaae8:	2200      	movs	r2, #0
  2eaaea:	4b08      	ldr	r3, [pc, #32]	(2eab0c <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script+0x24>)
  2eaaec:	6142      	str	r2, [r0, #20]
  2eaaee:	61c2      	str	r2, [r0, #28]
  2eaaf0:	6242      	str	r2, [r0, #36]
  2eaaf2:	62c2      	str	r2, [r0, #44]
  2eaaf4:	6342      	str	r2, [r0, #52]
  2eaaf6:	4a06      	ldr	r2, [pc, #24]	(2eab10 <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script+0x28>)
  2eaaf8:	447b      	add	r3, pc
  2eaafa:	6041      	str	r1, [r0, #4]
  2eaafc:	589a      	ldr	r2, [r3, r2]
  2eaafe:	1c13      	adds	r3, r2, #0
  2eab00:	3308      	adds	r3, #8
  2eab02:	323c      	adds	r2, #60
  2eab04:	6003      	str	r3, [r0, #0]
  2eab06:	6082      	str	r2, [r0, #8]
  2eab08:	4770      	bx	lr
  2eab0a:	46c0      	nop			(mov r8, r8)
  2eab0c:	0038908c 	.word	0x0038908c
  2eab10:	00000a74 	.word	0x00000a74
