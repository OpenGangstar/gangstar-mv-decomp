/* _ZN14ScriptCommands10ScriptPlayC2EP6Script
 * ScriptCommands::ScriptPlay::ScriptPlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61020
 * Address: 0x002ea745  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61020
 * Status: analysis listing
 */

002ea744 <_ZN14ScriptCommands10ScriptPlayC2EP6Script>:
  2ea744:	2200      	movs	r2, #0
  2ea746:	4b06      	ldr	r3, [pc, #24]	(2ea760 <_ZN14ScriptCommands10ScriptPlayC2EP6Script+0x1c>)
  2ea748:	60c2      	str	r2, [r0, #12]
  2ea74a:	6102      	str	r2, [r0, #16]
  2ea74c:	4a05      	ldr	r2, [pc, #20]	(2ea764 <_ZN14ScriptCommands10ScriptPlayC2EP6Script+0x20>)
  2ea74e:	447b      	add	r3, pc
  2ea750:	6041      	str	r1, [r0, #4]
  2ea752:	589a      	ldr	r2, [r3, r2]
  2ea754:	1c13      	adds	r3, r2, #0
  2ea756:	3308      	adds	r3, #8
  2ea758:	3234      	adds	r2, #52
  2ea75a:	6003      	str	r3, [r0, #0]
  2ea75c:	6082      	str	r2, [r0, #8]
  2ea75e:	4770      	bx	lr
  2ea760:	00389436 	.word	0x00389436
  2ea764:	0000281c 	.word	0x0000281c
