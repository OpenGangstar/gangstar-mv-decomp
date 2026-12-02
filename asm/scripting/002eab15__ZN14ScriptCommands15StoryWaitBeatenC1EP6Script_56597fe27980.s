/* _ZN14ScriptCommands15StoryWaitBeatenC1EP6Script
 * ScriptCommands::StoryWaitBeaten::StoryWaitBeaten(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72165
 * Address: 0x002eab15  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72165
 * Status: analysis listing
 */

002eab14 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script>:
  2eab14:	2200      	movs	r2, #0
  2eab16:	4b08      	ldr	r3, [pc, #32]	(2eab38 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script+0x24>)
  2eab18:	6142      	str	r2, [r0, #20]
  2eab1a:	61c2      	str	r2, [r0, #28]
  2eab1c:	6242      	str	r2, [r0, #36]
  2eab1e:	62c2      	str	r2, [r0, #44]
  2eab20:	6342      	str	r2, [r0, #52]
  2eab22:	4a06      	ldr	r2, [pc, #24]	(2eab3c <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script+0x28>)
  2eab24:	447b      	add	r3, pc
  2eab26:	6041      	str	r1, [r0, #4]
  2eab28:	589a      	ldr	r2, [r3, r2]
  2eab2a:	1c13      	adds	r3, r2, #0
  2eab2c:	3308      	adds	r3, #8
  2eab2e:	323c      	adds	r2, #60
  2eab30:	6003      	str	r3, [r0, #0]
  2eab32:	6082      	str	r2, [r0, #8]
  2eab34:	4770      	bx	lr
  2eab36:	46c0      	nop			(mov r8, r8)
  2eab38:	00389060 	.word	0x00389060
  2eab3c:	00000a74 	.word	0x00000a74
