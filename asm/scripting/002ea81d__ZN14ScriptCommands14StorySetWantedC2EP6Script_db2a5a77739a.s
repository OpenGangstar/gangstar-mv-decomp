/* _ZN14ScriptCommands14StorySetWantedC2EP6Script
 * ScriptCommands::StorySetWanted::StorySetWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69986
 * Address: 0x002ea81d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69986
 * Status: analysis listing
 */

002ea81c <_ZN14ScriptCommands14StorySetWantedC2EP6Script>:
  2ea81c:	2200      	movs	r2, #0
  2ea81e:	4b06      	ldr	r3, [pc, #24]	(2ea838 <_ZN14ScriptCommands14StorySetWantedC2EP6Script+0x1c>)
  2ea820:	60c2      	str	r2, [r0, #12]
  2ea822:	6102      	str	r2, [r0, #16]
  2ea824:	4a05      	ldr	r2, [pc, #20]	(2ea83c <_ZN14ScriptCommands14StorySetWantedC2EP6Script+0x20>)
  2ea826:	447b      	add	r3, pc
  2ea828:	6041      	str	r1, [r0, #4]
  2ea82a:	589a      	ldr	r2, [r3, r2]
  2ea82c:	1c13      	adds	r3, r2, #0
  2ea82e:	3308      	adds	r3, #8
  2ea830:	3234      	adds	r2, #52
  2ea832:	6003      	str	r3, [r0, #0]
  2ea834:	6082      	str	r2, [r0, #8]
  2ea836:	4770      	bx	lr
  2ea838:	0038935e 	.word	0x0038935e
  2ea83c:	0000149c 	.word	0x0000149c
